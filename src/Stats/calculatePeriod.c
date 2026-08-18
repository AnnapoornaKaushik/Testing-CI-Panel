/*
 * calculatePeriod.c - MEX function to compute orbital period
 *
 * Usage: T = calculatePeriod(a, mu)
 *   a  - semi-major axis (km)
 *   mu - gravitational parameter (km^3/s^2), default Earth
 *   T  - orbital period (seconds)
 */

#include "mex.h"
#include <math.h>

#define PI 3.14159265358979323846
#define MU_EARTH 398600.4418

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double a, mu, T;

    if (nrhs < 1 || nrhs > 2)
        mexErrMsgIdAndTxt("Period:nrhs", "One or two inputs required: a, [mu]");

    a = mxGetScalar(prhs[0]);

    if (nrhs == 2)
        mu = mxGetScalar(prhs[1]);
    else
        mu = MU_EARTH;

    if (a <= 0)
        mexErrMsgIdAndTxt("Period:invalidSMA", "Semi-major axis must be positive.");

    T = 2.0 * PI * sqrt(a*a*a / mu);

    plhs[0] = mxCreateDoubleScalar(T);
}
