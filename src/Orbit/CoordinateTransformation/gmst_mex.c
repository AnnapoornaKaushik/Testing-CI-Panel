/*
 * gmst_mex.c - MEX function to compute Greenwich Mean Sidereal Time
 *
 * Usage: gmst = gmst_mex(jd)
 *   jd: Julian Date
 *   gmst: GMST in radians
 */

#include "mex.h"
#include <math.h>

#define PI 3.14159265358979323846

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double jd, T, gmst_deg, gmst_rad;

    if (nrhs != 1)
        mexErrMsgIdAndTxt("GMST:nrhs", "One input required: Julian Date.");

    jd = mxGetScalar(prhs[0]);

    /* Julian centuries from J2000.0 */
    T = (jd - 2451545.0) / 36525.0;

    /* GMST in degrees */
    gmst_deg = 280.46061837 + 360.98564736629*(jd - 2451545.0) +
               0.000387933*T*T - T*T*T/38710000.0;

    /* Normalize to [0, 360) */
    gmst_deg = fmod(gmst_deg, 360.0);
    if (gmst_deg < 0) gmst_deg += 360.0;

    /* Convert to radians */
    gmst_rad = gmst_deg * PI / 180.0;

    plhs[0] = mxCreateDoubleScalar(gmst_rad);
}
