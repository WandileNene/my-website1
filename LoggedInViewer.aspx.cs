using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class LoggedInViewer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserType"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                string userType = Session["UserType"].ToString();
                string role = Session["Role"]?.ToString();

                requestSurveyCard.Visible = false;
                viewSurveyCard.Visible = false;
                manageSurveysCard.Visible = false;
                //custQuotationsCard.Visible = false;
                //quotationsCard.Visible = false;
                paymentsCard.Visible = false;
                managePaymentsCard.Visible = false;
                custProfileCard.Visible = false;
                surveyData.Visible = false;
                surveyProgress.Visible = false;
                sitesCard.Visible = false;
                teamCard.Visible = false;
                staffCard.Visible = false;
                //customersCard.Visible = false;
                reportsCard.Visible = false;
                if (userType == "Customer")
                {
                    requestSurveyCard.Visible = true;
                    viewSurveyCard.Visible = true;
                    //custQuotationsCard.Visible = true;
                    paymentsCard.Visible = true;
                    custProfileCard.Visible = true;
                    surveyProgress.Visible = true;
                }

                else if (userType == "Staff")
                {
                    if (role == "Surveyor")
                    {
                        viewSurveyCard.Visible = true;
                        surveyData.Visible = true;
                        surveyProgress.Visible = true;
                        teamCard.Visible = true;
                    }

                    else if (role == "Manager" )
                    {
                        reportsCard.Visible = true;
                        manageSurveysCard.Visible = true;
                        //quotationsCard.Visible = true;
                        managePaymentsCard.Visible = true;
                        surveyData.Visible = true;
                        surveyProgress.Visible = true;
                        staffCard.Visible = true;
                        //customersCard.Visible = true;
                        sitesCard.Visible = true;
                        teamCard.Visible = true;
                    } else if (role == "Admin") {
                        manageSurveysCard.Visible = true;
                        //quotationsCard.Visible = true;
                        managePaymentsCard.Visible = true;
                        surveyData.Visible = true;
                        surveyProgress.Visible = true;
                        //staffCard.Visible = true;
                        //customersCard.Visible = true;
                        sitesCard.Visible = true;
                        teamCard.Visible = true;
                    }
                }
            }
        }
       
    }
}