Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263282;
	b=IeAb5Y38tNYASZNAR6LE+5h55W38dRVlghtRMl0rYbrtiWI5rHDUroTBKtuEDd31+L/n
	 syUqJ4yl0pSF4JpP9AY4mFPPQwRb/G49cq6/hi3wvSF9SDrpYY3X9iEd1bWbTPwA34B8z
	 QCuHdWmyFnHDeH7DGNrXK2K2JTKDbYZZRToQxfCD/A16D2Ep8DiIzB+qB/qp9DWFwrwav
	 HjkyJM8DNLl5PVKyahyzR6kju6ZTGd31Pcj8//6c+vJI5aurcAtJBIUs7TlbrRm52e0ml
	 L5AyWLvdJZdBKlojlPmwjdwHNEY8xDKhuPKvchGxGrz32mlH4NNryG9RAH2X3qkznJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=UJYm5PysaKkFgIADv/gscBvkxwHeCf2e+EGFgzCSrbM=;
	b=qO9yjUQQ91H6paG5C3oQRoA1GO2NYTWTKbh9StSWdsWrZggc24acdfjNdKWv/apn0lEP
	 O3f895rBxUns9H74wQSYFb3fThp+ztsPIGRQ/Tq1aaeHBF4Th2Yfl1sspqWiaYUisUEa7
	 bsVroX9kFRvCRituZuOxUb98vcOtw+jA1WIVFnV5542dObTVNwAU1C9Q7AmfwKatQeoFZ
	 3UFgABin4dYeF3vj346Jmlr5BxUvJfWgi8Q9kC40Ir4pYeNjcIANZzmY5HLIqMd+ttfv+
	 VE5LEzXm+mEA8KUK9VpRb2JTc4/Ayq6B3Tvaeq22zLubCMLn6dLpDG4mLMFaidIyc4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Awh9waCg;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01390606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01390606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Awh9waCg
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXd4KNnzlfl5d;
	Thu,  3 Dec 2026 02:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263279; x=1798855280; bh=UJYm5
	PysaKkFgIADv/gscBvkxwHeCf2e+EGFgzCSrbM=; b=Awh9waCgFNN3iN8Zfq4AM
	b842JgAwacUGHd55m00e8t/vfiq/meM8DORcCl76pL8tmxGILkoAFBn4LcESOzLj
	yy28c2MTa2Rn0rWCbc0hm1JnJKLVnH/98qHz/r05QkyfZwzg0SoC+R8Yz07bVIMe
	+PkLMVVab0X4KJo0Y/62USzadbEeA3njDj7pRgDgHmJzboIuBsnHG2bmYdMd4i/h
	ZKtCc8LDXB/v/k+TNQR8A/hsTATA59qsvf8zJgU0U685gHJEEErEOGbzHdcLQgcT
	G2gQt4MkLYGctrbVNX0gbeZXYKvLxSD+7EFI9+9+ERT5D28qwphCmPVz6aFG0kGn
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id o_8k65Z613eF; Thu,  3 Dec 2026 02:01:19 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXb2k8nzlfpMp;
	Thu,  3 Dec 2026 02:01:19 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 45/52] block: Simplify the major_names[] traversal in blk_probe_dev()
Date: Wed,  2 Dec 2026 18:00:08 -0800
Message-ID: <855186cbaae6bdb6b02cf67c31d918ca63260ccd.1796261587.git.bvanassche@acm.org>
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

blk_probe_dev() only reads the major_names[] hash chain. Traverse it
with a struct blk_major_name pointer instead of a pointer to the
previous next pointer, as blkdev_show() already does. This change
prepares for annotating major_names[] with __guarded_by(): Clang's
context analysis verifies reads of major_names[] but does not yet check
accesses through a pointer obtained with &major_names[index].

No functional change is intended.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/genhd.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/block/genhd.c b/block/genhd.c
index 251a5b07baff..647765449670 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -884,12 +884,12 @@ static ssize_t disk_badblocks_store(struct device *=
dev,
 static bool blk_probe_dev(dev_t devt)
 {
 	unsigned int major =3D MAJOR(devt);
-	struct blk_major_name **n;
+	struct blk_major_name *p;
=20
 	mutex_lock(&major_names_lock);
-	for (n =3D &major_names[major_to_index(major)]; *n; n =3D &(*n)->next) =
{
-		if ((*n)->major =3D=3D major && (*n)->probe) {
-			(*n)->probe(devt);
+	for (p =3D major_names[major_to_index(major)]; p; p =3D p->next) {
+		if (p->major =3D=3D major && p->probe) {
+			p->probe(devt);
 			mutex_unlock(&major_names_lock);
 			return true;
 		}
