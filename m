Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263282;
	b=DATzZEA9mp83XpMuwQa57+aX8JHSm+3AxhoMo0aAfWA9H6rfqyxoYfXMamSI7X9mhVxx
	 x0f6EBONWustkduraCLL4l627b/+Add8cfoeFb00AWnbqFxZv5U28Tj980fVydLsWw4/a
	 Q6PMaoD7oTQgUuoiy/y9epZyXZ2fmT+9+pR0P5B1MFsrHW/CCwfR7eV25Ndpu/xwKNlCj
	 jBliaDmnsJBGRBRa6Py/Xet7iZ6zHUK5jJar0v2CMHF+476N5uye3ghCzWtMi6zEWEdBU
	 0Mpnl9SZCmQoCLaKx9XSTw/gL7AiYlQhrBCeeAOSNVWpJqQwIxxxPvcukeRxoen7TOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=uTV2/qpBL8iKGoXmToDpHrtxr0ml4kg5YgEq0KSueIU=;
	b=o6f1GThfUIiWTtcXwZhni4r7x+b/1yOBimEmxpe07wDjfPq0+jUlG6ff6ZR0qXJ6ifp3
	 EsYYBPoYZC2WY87e/qzi5WfIifgcz18sq45tswsWDjfF1tixIJi5BypFEPgUZZ2o1BL2R
	 vQ4K20BX6VZK+qqQEd1IMeWZc+ZRrhR6nsphNnzbyPAMGQCaKQ0+SmcAgTc6vebJm9/uQ
	 V47v4AP5OcuhygrMRy5C9Xj/6Vi35wUK1PmSkixWLvtBH68ok1llX+Cvk+2GUq0hWnUgd
	 GH9DbiwKuRe22ZNmfG0EldOwBWk3knj+fgj5p+MDsVut0MiW0BWNpFCb6mDkWjKjFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LukTYXae;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737C7606A32F
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LukTYXae
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXf0mhkzlfpMp;
	Thu,  3 Dec 2026 02:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263277; x=1798855278; bh=uTV2/
	qpBL8iKGoXmToDpHrtxr0ml4kg5YgEq0KSueIU=; b=LukTYXaeWgP3w6zYofo12
	sHL+o+mHtMYotP1aR5DFzBH77xSlz3m5dCLd2cOj1TNxC/qOcBaI8mW8D4DQ9YRy
	VcyjLmRwYPiqwKBItAINtxFkT/ElKA54NQ01FVqZZa4An1aOabUeBqwrXypWI7xV
	gR2lRXI6Ihn5BFsfZyiUYZ8EnFZHRSKtqE9h7tmowfvVu+NkWnl8gP1glCT2jDAJ
	PQBDGIWjNP+JyXGcMjdKP3+h3OeRUQhG3HSoPeW7g+DwMFQDzu7Pxbo0aviCaFly
	S/dtpVRvc0+YNYq9jjf8uOn/dq7aGWTheXidEFsyetkVJGT4L+xBYI5O4AgH4bII
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id B0NdDr8oPy7H; Thu,  3 Dec 2026 02:01:17 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXY4Y0wzlfl6N;
	Thu,  3 Dec 2026 02:01:17 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Jonathan Derrick <jonathan.derrick@linux.dev>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 42/52] sed-opal: Add __must_hold() annotations for dev->dev_lock
Date: Wed,  2 Dec 2026 18:00:05 -0800
Message-ID: <f51bd7f1c6c6b461485f06cb6eae7de092455750.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The Opal session and suspend-key handling functions must be called with
dev->dev_lock held. Annotate these functions with
__must_hold(&dev->dev_lock) such that Clang verifies that all callers
hold that mutex:
- execute_step() and execute_steps()
- opal_discovery0_step()
- end_opal_session_error()
- add_suspend_info()
- setup_opal_dev()
- __opal_lock_unlock()
- __opal_set_mbr_done()
- opal_lock_check_for_saved_key()
- opal_read_table() and opal_write_table()

Annotate both the forward declarations and the definitions of
opal_discovery0_step() and end_opal_session_error().

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/sed-opal.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/block/sed-opal.c b/block/sed-opal.c
index 79b290d9458a..1296ad145465 100644
--- a/block/sed-opal.c
+++ b/block/sed-opal.c
@@ -224,8 +224,10 @@ static const u8 opalmethod[][OPAL_METHOD_LENGTH] =3D=
 {
 		{ 0x00, 0x00, 0x00, 0x06, 0x00, 0x00, 0x08, 0x01 },
 };
=20
-static int end_opal_session_error(struct opal_dev *dev);
-static int opal_discovery0_step(struct opal_dev *dev);
+static int end_opal_session_error(struct opal_dev *dev)
+	__must_hold(&dev->dev_lock);
+static int opal_discovery0_step(struct opal_dev *dev)
+	__must_hold(&dev->dev_lock);
=20
 struct opal_suspend_data {
 	struct opal_lock_unlock unlk;
@@ -522,6 +524,7 @@ static void check_geometry(struct opal_dev *dev, cons=
t void *data)
=20
 static int execute_step(struct opal_dev *dev,
 			const struct opal_step *step, size_t stepIndex)
+	__must_hold(&dev->dev_lock)
 {
 	int error =3D step->fn(dev, step->data);
=20
@@ -536,6 +539,7 @@ static int execute_step(struct opal_dev *dev,
=20
 static int execute_steps(struct opal_dev *dev,
 			 const struct opal_step *steps, size_t n_steps)
+	__must_hold(&dev->dev_lock)
 {
 	size_t state =3D 0;
 	int error;
@@ -686,6 +690,7 @@ static int opal_discovery0(struct opal_dev *dev, void=
 *data)
 }
=20
 static int opal_discovery0_step(struct opal_dev *dev)
+	__must_hold(&dev->dev_lock)
 {
 	const struct opal_step discovery0_step =3D {
 		opal_discovery0, NULL
@@ -1238,6 +1243,7 @@ static int start_opal_session_cont(struct opal_dev =
*dev)
=20
 static void add_suspend_info(struct opal_dev *dev,
 			     struct opal_suspend_data *sus)
+	__must_hold(&dev->dev_lock)
 {
 	struct opal_suspend_data *iter;
=20
@@ -2541,6 +2547,7 @@ static int end_opal_session(struct opal_dev *dev, v=
oid *data)
 }
=20
 static int end_opal_session_error(struct opal_dev *dev)
+	__must_hold(&dev->dev_lock)
 {
 	const struct opal_step error_end_session =3D {
 		end_opal_session,
@@ -2550,6 +2557,7 @@ static int end_opal_session_error(struct opal_dev *=
dev)
 }
=20
 static inline void setup_opal_dev(struct opal_dev *dev)
+	__must_hold(&dev->dev_lock)
 {
 	dev->tsn =3D 0;
 	dev->hsn =3D 0;
@@ -2902,6 +2910,7 @@ static int opal_reverttper(struct opal_dev *dev, st=
ruct opal_key *opal, bool psi
=20
 static int __opal_lock_unlock(struct opal_dev *dev,
 			      struct opal_lock_unlock *lk_unlk)
+	__must_hold(&dev->dev_lock)
 {
 	const struct opal_step unlock_steps[] =3D {
 		{ start_auth_opal_session, &lk_unlk->session },
@@ -2923,6 +2932,7 @@ static int __opal_lock_unlock(struct opal_dev *dev,
 }
=20
 static int __opal_set_mbr_done(struct opal_dev *dev, struct opal_key *ke=
y)
+	__must_hold(&dev->dev_lock)
 {
 	u8 mbr_done_tf =3D OPAL_TRUE;
 	const struct opal_step mbrdone_step[] =3D {
@@ -2936,6 +2946,7 @@ static int __opal_set_mbr_done(struct opal_dev *dev=
, struct opal_key *key)
=20
 static void opal_lock_check_for_saved_key(struct opal_dev *dev,
 			    struct opal_lock_unlock *lk_unlk)
+	__must_hold(&dev->dev_lock)
 {
 	struct opal_suspend_data *iter;
=20
@@ -3297,6 +3308,7 @@ EXPORT_SYMBOL(opal_unlock_from_suspend);
=20
 static int opal_read_table(struct opal_dev *dev,
 			   struct opal_read_write_table *rw_tbl)
+	__must_hold(&dev->dev_lock)
 {
 	const struct opal_step read_table_steps[] =3D {
 		{ start_admin1LSP_opal_session, &rw_tbl->key },
@@ -3313,6 +3325,7 @@ static int opal_read_table(struct opal_dev *dev,
=20
 static int opal_write_table(struct opal_dev *dev,
 			    struct opal_read_write_table *rw_tbl)
+	__must_hold(&dev->dev_lock)
 {
 	const struct opal_step write_table_steps[] =3D {
 		{ start_admin1LSP_opal_session, &rw_tbl->key },
