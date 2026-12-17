Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523190;
	b=cms3NN3rqWmC43mdp9Xl5cTHZjgLR716HiSl+LoI9yQDRapgipMS2pdfsy3D4Z9MWHfb
	 00ijWLURrO7ShrREls9aIY3DFks2NE2oM+LFbdr9pFd/C2v1exmdf7/PvMsojh0rPXiK0
	 FWegoqJee8XjtIVenWL7AD43/3rCouwOKoFHEZ/pp2q76jypGzQBEunQU6Xsilzxg81+E
	 hs4BTSWoWqMb2UBPSVTJzV7VUwuS/6KZ1bunCt7Z99PMCtGgUd66302NCtWuzcNcYz5qm
	 WPxtNoo8+VjZkdXP2XNcQzmnPgt6mRxxqJasJuE+C39OhNsyYGmNgjZnrcUaGqhjH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cbM3UT0YsldK0Diw907k+/F7yf11L1d6XF/qKK6BVDI=;
	b=2qEwSMt0BQvS/taACidhuX9Ffqfd2qND8xL6GMvH898gp07dqwH1x4aPZL2nlf6hKvcn
	 7VjKu++kvqzTRsscTCuf/LSUq34Al3xgKAMisPctJNfg4B0kh1EkufNXsLhbeZ7TkSSu8
	 /jC6xs/tGkP/I5FINRxSWsszghF8ctc3Aim2RjsvDt11QehsxhBL8j2483XCVwSAScQ9q
	 L3JX+s+UDDcWxAJXaQ9IfPqWw5vqTGKn4r9ALasOWKkfvbDFD4VzE0XPa7pY6pnMzD42p
	 SMk/F5CYKK/6i/TF/KSEnBbGc4s0vXKqRh/i5SmeE65Jm3sFZ/GqH2B3XKDnwNbzJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUkw4wYQ;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31477606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 15:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUkw4wYQ
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b959916493so103778a91.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523189; x=1798127989; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbM3UT0YsldK0Diw907k+/F7yf11L1d6XF/qKK6BVDI=;
        b=QUkw4wYQs557kgtKxmQet3PMzmP/pxJrgeNOUIIycu+/gKkGP4FQ3/6hc42iWXNkU2
         x1u1gsBizPB4FEZKLTPRVWwrzYd03jqUDTAEe3YKRUFJ7jtpoOjdT/uMfPqyYb34j4iF
         OI88an6DeQ0zk0iSmx5vSVBMxd8w7AK1TFFA3q7d7ULjs0WZUwS1d6Ugf7CXYvWa/O/P
         UPR5nF6YSkThWH4Lq/Gy7yJAXBmSu3GMfuCfWxMpXN7Eix/JbuTG2p7yrh0OptoKt+6V
         W0ozZOZPC+7NQc/JfKREnM10FfhHQiq1OSNZuDs+MFntDvj06erA3YRdJ/ShjkMP5E/j
         m7uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523189; x=1798127989;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbM3UT0YsldK0Diw907k+/F7yf11L1d6XF/qKK6BVDI=;
        b=Fl+XOuYgSqByJnnyAU2ocwYf1kGpy9vozX4lFByRJvg0/a5Q8lxH4C43FOzB4dEhMA
         aqrBFxbgJ5/S6wBGfCuCtODvaICrmoMqifR4/Bm0Q9J3Mtvq6mwRAfwas7hNRCgfAvxz
         TWcQ6jZitECMZA8OL0I4IAt5GjArxLpZchocKJPzODwJYon0dX08ijxnyizJ/7aTBQS/
         LBD/G+4NYFcurC3zS4x0DcXo0Nt355wlgaG2VYkAouQBpCUoyzIyJQLB7GnLNjGh/v+D
         asB9+C4zwbX2ZivkLzS1/ScysIqDf8MgLpG6yqwKyJThHRhQ5IjRNp9F4qQ13AocT6Eq
         ZaCw==
X-Gm-Message-State: AB4q+uF7RPHUXpXg1cdiTzwB7RQTj65zfLjOs4G8yMWq1iayrolSzA+h
	KKsMUWakIF5CPvAI0HtBQFwxyx67PBZvZkI8thJ+Vrtur7Nq9i7W1bBX
X-Gm-Gg: AZFdTZfm+A70fZJfijnYGFIjW5FtJNj2urZTk8bIAC9XD6sZNgpk/6wRi0vrVkWg/CM
	qD9eFrvsBux2JSiOVbBryYUmOwdyOpUHfTiIn8/oirDzrWs8DeQbINPEj2wjop4JT/xw6c1AWPM
	8s5mumsb7YchQfRv5RPiVLORIcFyHx0Qh5Z3d+k4bYprMlVpdHV6EBOBz3mqCTJqLm+3FRNEkmT
	M/G+XGIqZwh81Nb7s3AtIGG8dPOdrBYh/fQj+Co9jONUK+HMh5MgU/xqnV9W4yuB1YMI+bwk0Bd
	DR7jjD+cVVhIJJxWXYKG3KuiKNQlyXMqegNhO6qrM5C6394HVPngTkX0EQM43ESwPnHWP/SmFfT
	/opU3Bc9zUOkgfv3FqKx6amgZawawYJEBJTeJ5skBTsarUjIyXQifcBXj7k0rCfH/SeMUoB/x8p
	j2RsXcIS3d1rKHxPDDaN9GYPENjUKXa4kalj6Iou4U1vPzSac6qTgKV0nwcp1gi0pVnF3MydTA0
	3IPW9I51NdxwwWP4OoMGyASayBtH9FxhRGG3moAmW5DEdgYGDh4USRxkGB35sGG2QJxgsBpzsV4
	EtpTBl6q8BXYUEFPNUq8NHyI8tA310xc2peekvnr2yWU/Ce8gdO+LMLN8XbxjGEcPW5nqT6jBA/
	lwLKeoyHM4WZUF6g0mKRww6WKwOwkZMtcHXTH
X-Received: by 2002:a17:90b:3848:b0:3b7:e58d:8cad with SMTP id 98e67ed59e1d1-3b96f55a350mr3229552a91.1.1797523189416;
        Thu, 17 Dec 2026 07:59:49 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm17500717a91.15.2026.12.17.07.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:59:48 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	Keith Busch <kbusch@kernel.org>,
	Chaitanya Kulkarni <chaitanyak@nvidia.com>
Subject: [PATCH blktests 1/3] src/dio-offsets.c: compare iov_size bytes in test_max_vector_limits()
Date: Thu, 17 Dec 2026 23:58:57 +0800
Message-ID: <20261217155859.403492-2-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217155859.403492-1-zwwe1f@gmail.com>
References: <20261217155859.403492-1-zwwe1f@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

test_max_vector_limits() writes 320 vectors of iov_size bytes, each
followed by a gap of iov_size bytes, and reads them back into a zeroed
in_buf. It then compares logical_block_size / 2 bytes at each vector,
the vector length of test_unaligned_vectors(). When iov_size is less
than half a logical block, the compare runs into the gap after the
vector, where in_buf is zero and out_buf is random, and reports data
corruption that isn't there. block/042 fails like this with scsi_debug
on arm64, where dma_alignment is 63, so iov_size is 64:

  dio-offsets: test_max_vector_limits: data corruption at offset 64/256: Input/output error

It fails the same way with scsi_debug sector_size=4096, and with a
loop device with direct I/O and --sector-size 4096 on a file on ext4
(iov_size 512). When iov_size is a whole logical block, only the first
half of each vector is compared.

Compare iov_size bytes, the length of each vector.

Fixes: a37b49d85ac0 ("block: add test of direct io offsets")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 src/dio-offsets.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/src/dio-offsets.c b/src/dio-offsets.c
index 29683d4..34a267a 100644
--- a/src/dio-offsets.c
+++ b/src/dio-offsets.c
@@ -604,7 +604,7 @@ static void test_max_vector_limits()
 
 	for (i = 0; i < vecs; i++) {
 		offset = i * iov_size * 2;
-		compare(in_buf + offset, out_buf + offset, logical_block_size / 2);
+		compare(in_buf + offset, out_buf + offset, iov_size);
 	}
 }
 
-- 
2.53.0

