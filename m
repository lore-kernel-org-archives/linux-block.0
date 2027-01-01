Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762588;
	b=ShompHu+A5rSOtY7qrNF8Owew/RmrQ0c60qR0esUOnR7tsKDv81l97OwGKIUsP1eExPd
	 YpZFYj727mTKmLuDn8vYp1Qmvo0ks5nMX7eqHCPqk8tSUkRI9C2zI1tzRHPj/+yqLfTfU
	 0+hmDw1rKcrjZQIF0W2Obx8FiUHF3jf5rAo0a6T9bkaPMa10V2L1z/gw/0nJq7jAFUOWH
	 bgAi7RekUiwukDOaPTMSh5cYuZpjWPpFc+sHNW10BYlqfU4YuyVuNXZS/ucyMBKvATrx1
	 4zVDUBbPZoai4nAcTOXP8r1UWfvO1YHGu/mRQACV2/ZxGbOBxOKJYwpCg8QVQFB+8+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=l/Iw8bO11CgNlSw9O6kMTCHJqowAsMCWsFeSlQIAM04=;
	b=ImWDtlgIhpimFZVa7pWbp+l6G3mbxVTBPPGWf0cEjTh7ABrtvz6C8rxuH1BHt23VKPMK
	 gI/MFO4C5V4DOTmBv1IjhNALlYGwMvjkQD5wYUnGxgRp8/lyZRX3W6eASFfn2QWH+RdbJ
	 6Qp21llsOJzqeYzpL2edmt9gqDdAwfIqlYwWlOAOsEgVrGQdmM3J9wJlFjwPiCmXWkT6m
	 FWEEh21Smf43wdxJz9gZ88SvZSViVCvzULW/fP2bpmi5dsob4dD2sJJmDeGdc8XocqsBE
	 MxIs5whV0Jl2KiMtNa3F9ywlR3tPmhR3OqY2ESnmwAq0/uWRr4WTBF0ZTajp/MlAHow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVRwdbXA;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B89E606A684
	for <linux-block@vger.kernel.org>; Fri,  1 Jan 2027 00:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B89E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVRwdbXA
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7438101f8f.1
        for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 16:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762587; x=1799367387; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l/Iw8bO11CgNlSw9O6kMTCHJqowAsMCWsFeSlQIAM04=;
        b=PVRwdbXAjNtA4fccD3+u4U3H/5G3eo5g/KOEERrL9yLu7BBTk3dPVhnyzj3ZoNu1/s
         QymH9UkbLVfCMLxZ+wbDd2NHk31hT4uc/Uypk6lT1R+eIYTfw/rAT4ojyx5636Edrv7X
         f5x9FwKtYvBNLkudTzhvyHkbCmRAlPHf2l3pmQ6bRHQq+JbsUeev4924G2N7q5HokGJl
         LHIQgTVXvB3Faaoc9Jp737uzKqPlPcBy/poKvbQtCYHxhL55E7IoPzRztUkEGX63n7ta
         x4TjJVtR6lC2t9ObnwKagU8GWUg30/EAx4MNcfuGP2rqYr1FTrjj5Vj+VvKLSmF4/8xf
         bqww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762587; x=1799367387;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l/Iw8bO11CgNlSw9O6kMTCHJqowAsMCWsFeSlQIAM04=;
        b=CKWV9YFPZNGpHJbFokHrxg9aW5LDdZ2lrlEJyt+QxIEgKlkhpBEqYK/9azdylcKtcT
         UqGyicpfJzBRQxKLVMWKJEEBJ9EwmYospA1RHmuP57QCNYiQJzPWrXtkgxPB53zC04vH
         FKRzVJmHdOhnu/NXrpKAwdTR8z/bwbUki4wH6w8NK4H+7Pgr+d3ByXJSvwQpsVg0flmw
         jAprLhpTqplnNEL7Dnn9fIzKgrB3SpbGodpX2UM+lw3/HbIiEYEPMP1TB9jn7+GphMB6
         0nicgu03G32xAXlzjUSymvDth+9BiLxMmB8jLAQZnnBbyoDk7BjIWs/z0JaqmcTXl2BV
         EEKQ==
X-Gm-Message-State: AB4q+uHUAodsCQHE14GI5+BUdxynjPLk4sfJtmojqWBL+4cAm8HkQ44p
	SfN0ll7uzK9NMDCXrF2gXFNk4KfgK06qMyeUB8DhrbnvS8zFYJ6rwEmH
X-Gm-Gg: AZFdTZd/mNJSfktLrX3gVvL6Ylmq/lQfkvhnwRBVZg8wns4rfan+/41efEd9cNsyX76
	Ie5kpmHPtqJklFnHSgNPET4Mt4ci3EcQejkuRkdzBToEcQwmJv93F0F8Xe6TV1gTPSwgVxLH7pf
	dns9E/6NzKu67rFGeZkGL3yzo1S0JBfb7quqIgfoag0TFk8i0Bajzd37vVYGtg/K2WYBT4Jp4Zj
	4++X7vHyNWKbhUdBWzB2t9yP5K8nHdaD0HgcZ5l+aAMNvz3lh4s5FQwY+D5Hgn7oWeRACt/T1hD
	wM7dKdXbkTHPsxZmwxIZV8By5QwOOBwzMY6gclo+T+x8EmK++8TdM8SguIYQCkc0nLMdhIVd80J
	4CCj0HvK7AQmZSEPKCvRoy5nssR0LSFmky/8kG4GKDroTWJWXUpgS93Do/cWSncjpHZmUanQ7RZ
	nKCpfeRjFpGcMdMybbGDqHh9eUWDNyJx0I1xW5t6OokCSjnbSW5BR+XOTi2gWxMEdzpm9Vm8omF
	2F6xlnA/L/OGg+TWYvYPqGwcsW4Y2SSZRD9SR5w9U1G5E7NkGgGZx+4HqXTKZfE7mb5r96HB0rB
	0Us6s/vvAMyLcTbbew3jOI5OaAXXv9EwvO0IVSHlmIerPDY6VfkchLgKSLc=
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id ffacd0b85a97d-4f00dbfff8dmr48857929f8f.23.1798762586698;
        Thu, 31 Dec 2026 16:16:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm81303039f8f.17.2026.12.31.16.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:20 +0300
Subject: [PATCH] ublk: don't walk the spliced batch fetch list without
 evts_lock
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
Message-Id: <20270101-ublk-batch-cancel-uaf-v1-1-7edf6de478a9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtYWpjoq4iHNKYuOqq0qwhj7
 27djt/h/xcomk0LnLsFsn6s2Cs10KEDGTndFe3WDK53AznfYw3TEwPPMqJwEp2wckQlPhLJycf
 BQ2vfWaN9t+/lurvU8FCZ/zNY1x/dYL2MeQAAAA==
X-Change-ID: 20261230-ublk-batch-cancel-uaf-e1a711c93f63
To: Ming Lei <tom.leiming@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762585; l=2863;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=59xneHlspJA+aUfqvsDaaPUfA/2UjwCC8XAvg1g47Uo=;
 b=rdB2EdqfBHZSiqME/6HXK5ifkmHxzcbM/vATGiARKCa+XDyH9BlUSDEtjX7Ci8kB7SB7sxM8A
 MdbrLyK4i/1BsQWGe8lOsekFmMpSk/4Kjt4Oj5qNzgrD5q7a/drwAm3
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

ublk_batch_cancel_queue() splices fcmd_head onto a list on its stack,
drops evts_lock and then reads the first entry without the lock. At the
same time io_uring can cancel the same command from
ublk_batch_cancel_fn(), for example when the server exits while
STOP_DEV or QUIESCE_DEV runs. ublk_batch_cancel_cmd() then still sees
fcmd->node on the stack list, unlinks it, completes the command and
frees the fcmd. The stop path then passes the freed fcmd to
ublk_batch_cancel_cmd() and reads fcmd->node after the free.

Take each entry off the stack list under evts_lock before completing it.
ublk_batch_cancel_fn() then sees an unlinked node and leaves the command
alone, and io_uring_cmd_done() waits for any cancel that is already
running under uring_lock before the fcmd is freed.

Fixes: a4d883755399 ("ublk: add UBLK_U_IO_FETCH_IO_CMDS for batch I/O processing")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Based on current mainline (f69035c81d). The window is small: the stop
path has to be preempted between reading the entry and taking
evts_lock. No reproducer was run. Build-tested with LLVM=1 W=1 and
BLK_DEV_UBLK=m.

Josef's "[PATCH 8/9] ublk: claim commands under ub->mutex in
ublk_stop_dev()" from September took each fetch command off the list
under evts_lock as part of a larger rework. That series was superseded
by Ming's "ublk: don't dispatch to canceled io commands", which left
ublk_batch_cancel_queue() as it was, so this is the minimal version of
that hunk.
---
 drivers/block/ublk_drv.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 4f6a337b81..35f6e34079 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2956,10 +2956,23 @@ static void ublk_batch_cancel_queue(struct ublk_queue *ubq)
 		list_move(&fcmd->node, &ubq->fcmd_head);
 	spin_unlock(&ubq->evts_lock);
 
-	while (!list_empty(&fcmd_list)) {
-		fcmd = list_first_entry(&fcmd_list,
+	/*
+	 * ublk_batch_cancel_fn() may take entries off fcmd_list and free
+	 * them, so only look at the list under evts_lock.
+	 */
+	for (;;) {
+		spin_lock(&ubq->evts_lock);
+		fcmd = list_first_entry_or_null(&fcmd_list,
 				struct ublk_batch_fetch_cmd, node);
-		ublk_batch_cancel_cmd(ubq, fcmd, IO_URING_F_UNLOCKED);
+		if (fcmd)
+			list_del_init(&fcmd->node);
+		spin_unlock(&ubq->evts_lock);
+		if (!fcmd)
+			break;
+
+		io_uring_cmd_done(fcmd->cmd, UBLK_IO_RES_ABORT,
+				  IO_URING_F_UNLOCKED);
+		ublk_batch_free_fcmd(fcmd);
 	}
 }
 

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-ublk-batch-cancel-uaf-e1a711c93f63

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

