/*
 * calculateSMA.c - MEX function to compute Semi-Major Axis
 *
 * Usage: sma = calculateSMA(r, v)
 *   Returns semi-major axis in km
 */

#include "mex.h"
#include <math.h>

#define MU 398600.4418

double norm3(double *a) {
    return sqrt(a[0]*a[0] + a[1]*a[1] + a[2]*a[2]);
}

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double *r, *v;
    double r_mag, v_mag, energy, sma;

    if (nrhs != 2)
        mexErrMsgIdAndTxt("SMA:nrhs", "Two inputs required: r, v");

    r = mxGetDoubles(prhs[0]);
    v = mxGetDoubles(prhs[1]);

    r_mag = norm3(r);
    v_mag = norm3(v);

    /* Specific orbital energy */
    energy = v_mag*v_mag/2.0 - MU/r_mag;

    /* Semi-major axis */
    sma = -MU / (2.0 * energy);

    plhs[0] = mxCreateDoubleScalar(sma);
}
