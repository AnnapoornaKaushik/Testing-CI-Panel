/*
 * satellite_position.c - MEX function to compute satellite position from orbital elements
 *
 * Usage: pos = satellite_position(a, e, i, RAAN, omega, nu)
 */

#include "mex.h"
#include <math.h>

#define PI 3.14159265358979323846

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[]) {
    double a, e, inc, RAAN, omega, nu;
    double p, r, x_orb, y_orb;
    double cosO, sinO, cosi, sini, cosw, sinw;
    double *pos;

    if (nrhs != 6)
        mexErrMsgIdAndTxt("SatPos:nrhs", "Six inputs required: a, e, i, RAAN, omega, nu");

    a = mxGetScalar(prhs[0]);
    e = mxGetScalar(prhs[1]);
    inc = mxGetScalar(prhs[2]) * PI / 180.0;
    RAAN = mxGetScalar(prhs[3]) * PI / 180.0;
    omega = mxGetScalar(prhs[4]) * PI / 180.0;
    nu = mxGetScalar(prhs[5]) * PI / 180.0;

    /* Semi-latus rectum */
    p = a * (1 - e*e);

    /* Radius */
    r = p / (1 + e*cos(nu));

    /* Position in orbital plane */
    x_orb = r * cos(nu);
    y_orb = r * sin(nu);

    /* Rotation angles */
    cosO = cos(RAAN); sinO = sin(RAAN);
    cosi = cos(inc);  sini = sin(inc);
    cosw = cos(omega); sinw = sin(omega);

    /* Allocate output */
    plhs[0] = mxCreateDoubleMatrix(3, 1, mxREAL);
    pos = mxGetDoubles(plhs[0]);

    /* Transform to ECI */
    pos[0] = x_orb*(cosO*cosw - sinO*sinw*cosi) - y_orb*(cosO*sinw + sinO*cosw*cosi);
    pos[1] = x_orb*(sinO*cosw + cosO*sinw*cosi) - y_orb*(sinO*sinw - cosO*cosw*cosi);
    pos[2] = x_orb*(sinw*sini) + y_orb*(cosw*sini);
}
