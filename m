Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258731;
	b=vSawrbDeXnKkTublQ51OAj47viyCuuojP8jYpzjEfPYMbzdj24Dsk5LzptJFWor3Nqn3
	 Awt223hFP0qe/YJtVcFM2wIzPluGYhkUS5G7bOMRviYtTZX/RLjsZCjSmWeEBqXPvG09T
	 ao2se9dwV5vD3yYOUfyfWvoKrZMGYgM/hn3llI2TEPAPln+Yab0HLabKPAfIU/VEPTCWD
	 c0Mu091gXO8IQD/wCXEknpi0lepjUySYX5556GvgT+ICkk4RAnEx+yri2Shv6/yd7dG0u
	 1cOciy5sLnuQvHx1y1wQ5TMo3qrQmPm9JJq/C89/y06dcs3/Y6shK5rOa2G/FaHFk/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258731;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=lmAVWqSMM5V+o0sdxz/mwkJ2dIq4zjvJ5HfY92WwCbc=;
	b=p7MgAKJuiQ0zsV/f9F858f8kD0J/pdwHV/Da2h6dFBaKw72PVRfXiO2I1Q2Tb+nHNBlr
	 zt/zQxz3BwX44WRyIy6cTIqQSakb30a4csnlBBaxkMmh1/HGOqDNLQrdkyKDJQJwfXDHk
	 TXRCQwn+7EHBJ8Vb5PFDwt1fzdI/8ivEspqgfiPs+FrQrWazBMD5o+PegykaSv6dGwFm7
	 4J1cKr428iiJkI1IcnHDSLNNvS0YDmhSae/xVhHeIjWfOmkmhhJNLVJYdOgPd5VVkI+M2
	 unz4z7DwHOKPSwS1DW/o1Idj4hbETZCPwMSOpCEO02oSOxbUV6SDGaus1zHmwKXn+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhsc3rw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489AD606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 14:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fhsc3rw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72651F00936;
	Mon, 14 Dec 2026 14:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258730;
	bh=lmAVWqSMM5V+o0sdxz/mwkJ2dIq4zjvJ5HfY92WwCbc=;
	h=Date:From:To:Cc:Subject;
	b=fhsc3rw9Ctis9GpRr7KbpBePTidxIm7DP180Sat2+bc2/m9tCzpvPXR+UAt5bPdTP
	 XwKTvbUYoYFOo2wqS8HolP5cw3xpCOkI+6JN1z946dDz/Sc7FlN17XuCeCZpFUPd8X
	 OfT/Pz6Ts+Ptt4PeZrUeg2+snoAf8mnVsmv4bX3rVLv49LS2GNaTk5deRj0V/KLbiE
	 2qyhYxYdNf8uPnf24e97SBuzBF485i+cd+F7VNAJGuZFOwXquRZ+HCEgwDx3B51osf
	 4jL66g/eL9Zc0IgwgxLm7djG7Bl1b0EYBfgbGf/txMD64+f14H6VUbOizHYMmmk0+5
	 5WSbwbTIZOCoA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 629F3780043;
	Mon, 14 Dec 2026 09:32:10 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:32:10 -0500
X-ME-Sender: <xms:6v0fawWOPWg2AzdwwtSSk2hJoN8l0aluh7f6yOBw36u4FpjrTAhMfA>
    <xme:6v0fa_bJ-M1nETSLiYwKzJU-iJZrYdKDYTr5M9SPl2dE13sBTDpVL5l7r-sYcbSDF
    Swhv2tGvXu4-Su49MT3Z-B6dp9eVcWmIlitEXbOJf7YTaPVXM6hpB8w>
X-ME-Proxy-Cause: dmFkZTEGIy8WzGk1xGehK7MnDAsPsNOjKT69gM7pzeDi8+3dkUeNI+BfPmBs6dZtkKiOAM
    3mslMP411ZqIHbzxfBOJ1FSLQsBiqzf+eQ/s2E2N2ovMZ7bG3QQHGJ75MrE1pwK29c534v
    +kRzIr7VEyHxyDQFrteRVMSOUG75sQtf+LB502OuYQLAxngVpyIkFBPIwvhK/ejJ/pzCwv
    Tu8+Luh4tagDYEGO8qPOvS8p+AnLj6Da/2rP4MeuiNaZl0B8+CnMNyhDoqD0007ZeFyxGt
    Xoi6KZgOnnRzXhBW0IZzvmZ0Fho7RAEGO9qQduVgwqomCVkq7aZv7JZuAgjDB+7u0UCSIq
    Dj+AzTLApyffD3MGpXIrzjz8fhsuG/wWRjVvNSHGO6araOJsifUhoKs0CvgS2IE0EAAZJs
    YBI9TBoIPRvO2+23GPKCtkxII5jlQ5QyYrW+ct0dZfDso/OyUGMHW9f2X9d/yu7t4beYNL
    Ab2/VLzhNapQXbTCeDubSyun653m2kdCMtRmheeESR0f/CZXekq6GvulHvo/z27bRM8R9/
    oh0iR/vB0/hNjpcBcFJJtti9WDiqoLxL51MgrCCiVYIb/MIf4y+MKgCuGflUAyXRXjWfoK
    hSGUQVqOIHhsjwi0TcWy7gbHg3rc9kRU/bOeI4+za4NQUGLSQoV6mx4HDpdQ
X-ME-Proxy: <xmx:6v0fax_i60dL5pI6XdKlQSSA2efzSioWNL8ZbGKgOqtFT4BcFG-0gQ>
    <xmx:6v0fa_yAeDUe7CVb__HmLAD_5Ra0wfE1ZXLyINDek7VtJvVHDzsopA>
    <xmx:6v0fa-6uW-w8K9pWstqpOeWFFU1Y3kWio9QVN84EVkfezSN7iIBxpQ>
    <xmx:6v0fa29KBDiPAp976iU80McgSw0tyyZfm90wk_f4Q9hffBf47o55Sw>
    <xmx:6v0fazoplCik5WW6gA1ft68x_qQtu9JMr4pfuhtZXeOYmzTL11oDJ94U>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 36244F6008B; Mon, 14 Dec 2026 09:32:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A0HNqW_s5SwV
Date: Mon, 14 Dec 2026 09:31:50 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 "Ming Lei" <tom.leiming@gmail.com>, linux-block@vger.kernel.org
Cc: "Carlos Maiolino" <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
 linux-xfs@vger.kernel.org
Message-Id: <20261214091556.2677-1-mason@kernel.org>
Subject: [PATCH] blk-mq: only pass BLK_STS_AGAIN to REQ_NOWAIT bios
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

If a ublk or loop device fails a blocking direct write with -EAGAIN,
XFS corrupts file data or loses the error.

ublk and loop turn an -EAGAIN from their server or backing file into
BLK_STS_AGAIN. That status is only valid with REQ_NOWAIT, but
blk_update_request() also passes it to bios without the flag.

XFS itself uses -EAGAIN to retry a direct write, so it restarts this one
at the same offset, with whatever is left in the iov_iter. If the write
needs two bios, A and B, and A fails:

    before B is built:  B's data is written at A's offset
    after B is built:   nothing is left, and write() returns 0

The fix used here is to turn a request's BLK_STS_AGAIN into an I/O error
for each bio without REQ_NOWAIT.

Callers that retried after a driver's -EAGAIN, such as io_uring, can now
get -EIO instead.

Fixes: 8cd55087dc45 ("loop: Report EOPNOTSUPP properly")
Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc7.  Christoph pointed out
that the status isn't valid without REQ_NOWAIT:
https://lore.kernel.org/all/20261214065427.GB7743@lst.de/

XFS used to only retry unaligned writes like this, but since v7.4-rc6 it
retries aligned ones too.

The check is in the core because a request can hold bios with and
without REQ_NOWAIT.  In the bots' tests, that fixes zloop and rnbd too.
It doesn't cover bio based drivers, since raid5 returns BLK_STS_AGAIN on
purpose for discards during a reshape.

The downside is the lost retries.  Filesystems rarely set REQ_NOWAIT, so
most direct I/O to a file now fails at the driver's first -EAGAIN, even
with io_uring or RWF_NOWAIT.  On the raw device, io_uring now retries at
most once, because its retry is blocking.

 block/blk-mq.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c2..cacdafd065d4b 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -1007,8 +1007,17 @@ bool blk_update_request(struct request *req, blk_status_t error,
 		struct bio *bio = req->bio;
 		unsigned bio_bytes = min(bio->bi_iter.bi_size, nr_bytes);
 
-		if (unlikely(error))
-			bio->bi_status = error;
+		if (unlikely(error)) {
+			/*
+			 * BLK_STS_AGAIN is only valid with REQ_NOWAIT, and a
+			 * request can hold bios with and without that flag.
+			 */
+			if (error == BLK_STS_AGAIN &&
+			    !(bio->bi_opf & REQ_NOWAIT))
+				bio->bi_status = BLK_STS_IOERR;
+			else
+				bio->bi_status = error;
+		}
 
 		if (bio_bytes == bio->bi_iter.bi_size) {
 			req->bio = bio->bi_next;

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
