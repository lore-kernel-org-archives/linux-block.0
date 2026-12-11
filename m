Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000417;
	b=Kzy/bA9WTV1ctviaV4B4H9ExZC30y8XkBaQqSwcYwvMBzZgEChy+MjxQ4ayQQue1dTJu
	 zbi0bwkNcK1lO/OKsgp4hCb7aIMnpIKzdompmVS/DpCGK//vAct8glZzaLPXN4m/4KNIt
	 ydLXzozVQfi+gKpWW8xfyeTl8EaeCiddH361qcUUi6+lx1auTh41qNLEiO4G0cjy5uWjA
	 XZMvyzMBcUwegKeQ2oNwfDjubnv7QRKCn0sjf1wcn2FLsumgmpQ2NEtGhs3cROj58OY6F
	 Vl6vIFv8O+ybTXuPdek50V0GtIcX2sh2BpB60dwOC7ZEKkQ4rYIPpr5tfZFGc6NpcyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
	b=XGEscAZU6qSjFG8AytZNkaiJ+rNbL4ghfIT+c6CspCoROFj5W6jqEMt33CMXPWdcRRji
	 Zy/c2Ien1xvlU/hdg5YmjKzoYBca/ttUZm2wSWrNxAh6+5SSPywbQksYoxb+wrXMKEAfk
	 CAw6tQCIWajO2xulaUHZWSwzhpf4fq6pdfy6aB1aS/Wit3avxVY3mBLxHy2UvAVt3JlxZ
	 1jSKhodV5NhEddKPJki+vhIQzVsxhYpNzdadHjwB4/o8572TJgqg3BQHk2/sYFKV6kDNt
	 6JVv6m8aOv5w5S3KMrEPBU9QAIitQtSPr4dOS2IZKxuzv6x+MMznGp7HnRvF5txwb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HmoM6rML;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC0B606A690
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 14:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC0B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HmoM6rML
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so569986f8f.3
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 06:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000415; x=1797605215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=HmoM6rMLiD80ogKlVfi/H3tqLdCBZBDKgjarPsrWPREOdcc5U2MYKsFAqSRbZwdxrL
         bDsQFnvDRh/JAip58cC331uoTNj/09ManT+wbzhxdF03XJqAftXiSwVNiDWua3ND4xGk
         5K0YglkkYR4cdpLWmEjpRctZMffo93qUr4fbtvfjH3V6PEIh3Brj1oWX8rAIPmV1g73n
         dwbH2ioMIvLIdwOAX83H5qRAtaSxyxCNiP56sOqz8HM2uGwVQ2xCd/StqvhMr2Ydv6zn
         7HfenuAqTv7JN5VuKj5X6wp1ChnINLc8A4mu16VikhBnMRG1xRV0pUQvKC0WRRBTFn9c
         5RuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000415; x=1797605215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=k/Fjxf2cbyUxRcgH6hMtGDGiv4xA0YNsr/CHGGRhj84o+9yKsPDlkJaXSOy8jnGRSX
         CJuJvcBZ71IgAzmPzCZKo5QAN0B9fdjO0EmsO4cg5EfybRtjvIXX3MQ1s3b8rzBnacKI
         rGgSoiWBP7svQGgNJU1gttH7RfrxybSa1G8n4tSSjd8pPOMZxS27TkPmLhRYgqmPyO0/
         hE+07aHG31xcHts3mGHGA8cCv6EmNOe9LQWlu3LFXSdoPRfQa0duel8MVdAP99a6ToyF
         pWbsAHS+8vH//AiuoFEz90+4t7SlhRDhcuEUBC/aE4l8hc88f6a5JLmQxsDXfxhLA8Ei
         YGnA==
X-Forwarded-Encrypted: i=1; AL+hErGIazpIpPqFtExLXWH0BvgI2+dcaf4gkSx9YbxC/onG2wQ34UH8lM7uWDEVxJRTUHpWFNoLt8pWs1Rvsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQYWdUrR78Ry2kPHMi9xnpHOfYbYlPxIHN3ecCEMfFQzglxcil
	HVNMaLzvJIvjht/f+0Ca/PL1MD893UWFjjSMYsUPet+P2NrVlIDLOVvN6piMVataJyc=
X-Gm-Gg: AZFdTZddJeyrg5sODr8gmACN1Jo56rapluhuzK7GpPNTuLPjhtw5aCEqpFpreogaZI7
	msGaRq5SgLEWI4VjKriJBwuhJ48zK6axokxpB5SGA0GRd6ARWlebRBfBwBS5aTWBXs6H0QnRYSO
	kfzYIK/tLbeRCjsjMWeV8VitIMVP9LO160zNxVDx6na4Jtdty1E6VDyrdE5G7xnjE763dhv+xOU
	ypn4BzFFDwD3bkwx7l7pMIrfTSDIlPhPNTWKJHFwsdjgGRtr5IAk/FkFnSmUXjDm+IxG/17vn3V
	/uijTKo/Wa+Iyk0jEBEQo6/WvPxRzLJbzzXi+JLB2MsZ4lplyNdwjKBD5tCa97CMoOt6YmilYnN
	wNTAHvY8spwGYqONYzWEnapvPt9c69JNYgkrYTu16K6KXzuz/weKeRAmcGZNWOBKNRdpyQ8p/wf
	IYfBL+N55jNI2pnkSNt1Ti53WwR9JmtUuzkpWaJBCsXqn/xh77FbR6KZfKv2gaC0sLnHwmYEDMI
	zbIxTeCYeMM+RkjpJsLaqziEyidCkDDBYOe6q2SxbXi9lLT8OxclbswV2XQeDWpw78NSQd9giwC
	8g6Sc84ZvQFyLZQc/wluL/IhvS0qMDtyu4W5KnyZeSU38475zs0aagD7ME5LPR2+nKWmx3YtuMn
	QT6cR8xALQXJ7JojlOPgyxGrAL0gmHXYQdg==
X-Received: by 2002:a05:6000:24c7:b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4e33ea6bff1mr5254136f8f.23.1797000415210;
        Fri, 11 Dec 2026 06:46:55 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:54 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:52 +0100
Subject: [PATCH 2/5] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-2-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yehyeong Lee <yhlee@isslab.korea.ac.kr>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
accumulates the bit position s across the runs.  The bound was only
applied where bits are actually set: a clear run advanced s with no check
at all, so a peer could leave c->bit_offset past the end of the bitmap
once the bitstream ran out mid-sequence.  receive_bitmap() then carries
that offset into the next packet, where the plain-bitmap path computes
c->bm_words - c->word_offset, underflows it, and hands the result to
drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
before reaching bm_word_to_page_idx() and its BUG_ON().

Check each run against the remaining bitmap before advancing s.  A single
VLI code decodes to a run length of up to about 2^56, so checking after
the loop would leave s free to move far out of range (and in principle to
wrap) in the middle of the sequence; bounding every run instead keeps
s <= c->bm_bits as an invariant, which also means c->bm_bits - s cannot
underflow.  The set-run bound becomes redundant once that holds --
e >= c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather than
leave a check that can no longer fire.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 37ede990e714..c6185f563dde 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4538,12 +4538,19 @@ recv_bm_rle_bits(struct drbd_peer_device *peer_device,
 		if (bits <= 0)
 			return -EIO;
 
+		/*
+		 * A single run can be up to about 2^56, so check it before
+		 * advancing s: that keeps s <= c->bm_bits throughout and
+		 * leaves no way for s to wrap in the middle of the loop.
+		 */
+		if (rl > c->bm_bits - s) {
+			drbd_err(peer_device, "bitmap overflow (s:%lu rl:%llu) while decoding bm RLE packet\n",
+				 s, (unsigned long long)rl);
+			return -EIO;
+		}
+
 		if (toggle) {
 			e = s + rl -1;
-			if (e >= c->bm_bits) {
-				drbd_err(peer_device, "bitmap overflow (e:%lu) while decoding bm RLE packet\n", e);
-				return -EIO;
-			}
 			_drbd_bm_set_bits(peer_device->device, s, e);
 		}
 

-- 
2.56.0

