DECLARE  @Action		varchar(50),
  @CustID		varchar(13) = null,
  @ClaimID		int = null,
  @InvoiceID	int = null, 
  @NoteID		int = null,
  @Category		int = null,
  @Disposition	int = null,
  @NoteType		int = null,
  @Private		varchar(3) = 'N',
  @FromDate datetime = null,
  @ToDate datetime = null

  SELECT @CustID='79zela', @FromDate='01/01/2018', @ToDate='06/30/2025'
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
Select Distinct n.cust_id, n.ClaimID, n.InvoiceID, n.noteID, n.note, n.UserID, u.username, u.email, n.CreateTime, 
	c.[Description] As CategoryDesc, d.[Description] As DispositionDesc, n.NoteCategory, n.NoteDisposition, 
	n.Escalate, n.Resolved, 'CMS' NoteSource, 1 as CreditHistoryID, [Private], NoteType
From tblCustomerNotes (nolock) n INNER JOIN tblUsers u On n.UserID = u.UserID 
	Inner Join tblNoteCategory c ON n.NoteCategory = c.Category 
	Inner Join tblNoteDisposition d On n.NoteDisposition = d.Disposition 
Where (n.cust_id = @CustID Or @CustID Is Null)
	And (n.ClaimID = @ClaimID Or @ClaimID Is Null)
	And (n.InvoiceID = @InvoiceID Or @InvoiceID Is Null)
	And (n.NoteID = @NoteID Or @NoteID Is Null)
	And (c.Category = @Category Or @Category Is Null)
	And (d.Disposition = @Disposition Or @Disposition Is Null)
	And (n.NoteType = @NoteType Or @NoteType Is Null)
	And (n.CreateTime >= @FromDate Or @FromDate Is Null)
    And (n.CreateTime <= @ToDate Or @ToDate Is Null)

	SET STATISTICS IO Off;
SET STATISTICS TIME Off;

SET STATISTICS IO ON;
SET STATISTICS TIME ON;

	Select Distinct n.cust_id, n.ClaimID, n.InvoiceID, n.noteID, n.note, n.UserID, u.username, u.email, n.CreateTime, 
	c.[Description] As CategoryDesc, d.[Description] As DispositionDesc, n.NoteCategory, n.NoteDisposition, 
	n.Escalate, n.Resolved, 'CMS' NoteSource, 1 as CreditHistoryID, [Private], NoteType
From [tblCustomerNotes_partition] (nolock) n INNER JOIN tblUsers u On n.UserID = u.UserID 
	Inner Join tblNoteCategory c ON n.NoteCategory = c.Category 
	Inner Join tblNoteDisposition d On n.NoteDisposition = d.Disposition 
Where (n.cust_id = @CustID Or @CustID Is Null)
	And (n.ClaimID = @ClaimID Or @ClaimID Is Null)
	And (n.InvoiceID = @InvoiceID Or @InvoiceID Is Null)
	And (n.NoteID = @NoteID Or @NoteID Is Null)
	And (c.Category = @Category Or @Category Is Null)
	And (d.Disposition = @Disposition Or @Disposition Is Null)
	And (n.NoteType = @NoteType Or @NoteType Is Null)
	And (n.CreateTime >= @FromDate Or @FromDate Is Null)
    And (n.CreateTime <= @ToDate Or @ToDate Is Null)
SET STATISTICS IO Off;
SET STATISTICS TIME Off;