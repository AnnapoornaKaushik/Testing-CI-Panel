/*
 * calculateRAAN.c - MEX function to compute Right Ascension of Ascending Node
 *
 * Usage: raan = calculateRAAN(r, v)
 *   Returns RAAN in degrees
 */

#include "mex.h"
#include <math.h>

#define PI 3.14159265358979323846

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double *r, *v;
    double h[3], n[3], n_mag, raan;

    if (nrhs != 2)
        mexErrMsgIdAndTxt("RAAN:nrhs", "Two inputs required: r, v");

    r = mxGetDoubles(prhs[0]);
    v = mxGetDoubles(prhs[1]);

    /* Angular momentum h = r x v */
    h[0] = r[1]*v[2] - r[2]*v[1];
    h[1] = r[2]*v[0] - r[0]*v[2];
    h[2] = r[0]*v[1] - r[1]*v[0];

    /* Node vector n = K x h */
    n[0] = -h[1];
    n[1] =  h[0];
    n[2] =  0;

    n_mag = sqrt(n[0]*n[0] + n[1]*n[1]);

    if (n_mag < 1e-10) {
        raan = 0;
    } else {
        raan = acos(n[0] / n_mag);
        if (n[1] < 0) raan = 2*PI - raan;
    }

    plhs[0] = mxCreateDoubleScalar(raan * 180.0 / PI);
}
