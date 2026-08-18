/*
 * calculateInc.c - MEX function to compute orbital inclination
 *
 * Usage: inc = calculateInc(r, v)
 *   Returns inclination in degrees
 */

#include "mex.h"
#include <math.h>

#define PI 3.14159265358979323846

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double *r, *v;
    double h[3], h_mag, inc;

    if (nrhs != 2)
        mexErrMsgIdAndTxt("INC:nrhs", "Two inputs required: r, v");

    r = mxGetDoubles(prhs[0]);
    v = mxGetDoubles(prhs[1]);

    /* Angular momentum h = r x v */
    h[0] = r[1]*v[2] - r[2]*v[1];
    h[1] = r[2]*v[0] - r[0]*v[2];
    h[2] = r[0]*v[1] - r[1]*v[0];

    h_mag = sqrt(h[0]*h[0] + h[1]*h[1] + h[2]*h[2]);

    /* Inclination */
    inc = acos(h[2] / h_mag) * 180.0 / PI;

    plhs[0] = mxCreateDoubleScalar(inc);
}
