Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466032;
	b=BiWecdcqLrRIbOD2IkDfpMJLRFQZlPzRh2q9164yfwlIiHTHp9+WPQrIVvDTLvkTAl5E
	 uWsuehDDq1aX5MapuNHyM+W0m4OX2QP3pQ3czCf6uiZ/TzbjVp6U1m/gmXQM0J2D/cvep
	 GvVCyPylD4UOKbDaO6CeMXIrzGrBo0gmG9WQZRfq17OvshZXt5ibr3TlbxmtSR3ECnidA
	 QnZZefkkW6WU9NQraQawt3Td49ekg4WtbulTDa2KUCWmjrQeKqQtA9ONKDuTYbhhkQJJj
	 cAQjnNCAmdkvSp+8L2f/LvIlh8l0WUIMbBwl2C92VjUMNMr72ckJi810U+/fP6zGRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJ3aLZzEJ2NeB42EIVnoieL4DA+eqZ4+zr1S6J8dw+A=;
	b=Q/PzOKUtXZUQL8pFHZHbJZpvuwBPHVZuN5ZOQb4uwTVLZctw6hkTXKr1qldYRm56yxk9
	 2hs6ltNj49gUpjnPbpiLLxjkeZ7Vb/TBe+4jb/SiljLET330cFbM7Bo3oJneekBPEgRom
	 mqvuYQAAmNM6Tr+Lx7P8m5S4txxNAJt8kRxSP8WFZMaRnd2A+X7e7PSzbpnbNZxjP8OMO
	 hrF+gJmuiCR5RwLqU5OXm90/3iMCb7Kmbp3V1EAVnTxQQyYP8q5GMtmokNkhhfUjSb0yS
	 ABfe4PupJ2khjH8dkId3YJYpyh6QSZSMXPoSQ5x5s+6v4CadeO4X0bYAjjf9yJcP/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtNMEuaM;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71105606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71105606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtNMEuaM
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866146dc791so4153319a34.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466031; x=1799070831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJ3aLZzEJ2NeB42EIVnoieL4DA+eqZ4+zr1S6J8dw+A=;
        b=LtNMEuaMTDsTh38vvRPtpkJaWV3bozUxLnQbtZTMgHQrqFfQ0uU/KDlt81eUtZ7Rjn
         J/bLfPVaNdcx/fzGuY58fbhBRfpeLLjrvARX0wbkiJH6WOF/XOer3omLcAqFSdMuHiVI
         Yudo+fDeSxo4waTEb0vnz4+VsGX6BWaDzjtzSK9OK66i8wB8ORoMkyUP6/kl1JoycHpN
         I4jZyhiohhL6da1/5TI3DnDQrENXXLWg64OFb55yN9GjocPtzNIyGah3DjmpZKlKz52b
         tpYeV12UXaLI4+L0l++SNmDuUXWD2i6V0s3vPb9SwaAMmSMl9UaeJZWQ2mUSHR+QPCO7
         jrjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466031; x=1799070831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJ3aLZzEJ2NeB42EIVnoieL4DA+eqZ4+zr1S6J8dw+A=;
        b=orb79FpHBY6U98LYAdjSMGHO/j92VCnlEAic0TlzYyju8ixaIuJzF6MbM8NCYOOcE1
         NV7cYdMRwxl1pqsHFPwB9ILPpanHKDLSxnynPQBhR/UhMLmpgR3uleJ6aB3RVRZWfL2O
         LY2bPjUV8mkUuVnT7kgTmFMpMqEjFPF/nZezxHNGjDsPQkvqnlwtr2KBz6CnfuYcWvSY
         eTGlKIySomETBUbI9VV7G/4EpSVUnF0TRMv3ojneyy6IsLSjY6pHHousPzqv7CFePzLw
         2c4q1B4zkRUX9yiAIsTKJ3mlPV7wvuWjWhSC7Kg3oK+559RIrd+IG41qDorBax8AyhH5
         6xcA==
X-Forwarded-Encrypted: i=1; AL+hErF5tbOl2pg9uVMGB4YU+3RK4oEj40GjfBn2P8BTTWmRT/DEMcU0WbJ4pKyStgj2nZQ4MlG21kxHzxbA2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEB+jMlo7gnR/2M18JlRz2U7ZyiVKzlWfXNnUHztUS4bVAZJj0U
	Kzsz77bammNkjtNZUG1Zrm1z5UF8nAUuj9AyDHuKcPuGtxrMf8zDHl3k
X-Gm-Gg: AZFdTZetLJVH+lAlcikcV34Ezh4Tsb37niMR5IYZH7jvAyN0ALEneLm25d5COs+bgZq
	fsO0jmWyfJ421yNEFpp84YpdChcPcgd2qJIn8kXrhAQX0PWL6GYC3WBY7K22G8R+FpiGXmJ2LlX
	GkCm6xMFNZvDb0ZqmFXY5K0s7zS+c495PWUalrw2Y1Vk1U6KTImXqeP/jzRdNwg/6ceF+SUaGJG
	tJNL9JZsPZswyzFkdu7jibdnx4IKyqoQyC2MRVTqG4km/a2/3uM3TTbIspJYNw4IeM5N3lsb+44
	SoIPggvpn+DQjXeM8mXcel/y9qx1n3ia0b+Q4e+xKlQgGooQy0A+xFwNTRtRAg9r21C8JAXrsef
	BPCF3chzBDuUDWiqsCr6kXuvuYZl2xE336FTF7z/QFlkIxyAF6SuCmvTMpcqfGgf04OQLwuGgdD
	M/Hn2VDyzKtkThmiDfcUyDVtqmC7qZpSUVWlEaZC0dq8YYh12DY0TSvbPdGxRZXwiBTTvKewrEG
	FKJGm9+NopZm6AsHUGr47oA8/HXvbPRbU/byxRtaYxRU37qRnctyP8HxVivtbmbIXpc+/3hdUNf
	qJ6XvyaS9owAZ5T+NS6gK1///e48V76AGXRH7fhamIWX+XEywcPzFexs/w6IzpsXFU4PSyZJsN/
	eha62meWMwZ5l1pdc4TkEbIuCsIDk6RqwjkabEI3iVvjreYSdfPHvpg6R3KBcbZtTjLjuX8qxRd
	mZzMaT//rjneoaPoueramJB0d2GRu5NPKByFiGjHE=
X-Received: by 2002:a05:6809:20c5:20b0:4f1:a3ac:a637 with SMTP id 5614622812f47-589a396deb6mr8331420b6e.27.1798466031341;
        Mon, 28 Dec 2026 05:53:51 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:51 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 03/15] ublk: don't issue uring_cmd from fallback task work
Date: Mon, 28 Dec 2026 21:53:11 +0800
Message-ID: <20261228135323.3014430-4-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Jens Axboe <axboe@kernel.dk>

[ Upstream commit 845db023a8aeba8b14315a846dcfba31ee727fb1 ]

When ublk_ch_uring_cmd_cb() runs as fallback task work (e.g., because
the submitting task is exiting), the command should not be issued as
current is a kworker, not the daemon task. This can cause io->task
to capture the wrong task in __ublk_fetch(), leading to a task
mismatch warning in ublk_uring_cmd_cancel_fn().

Check tw.cancel and return -ECANCELED instead of issuing the command
from fallback context.

[ Ming: adapted: 6.12.y has no tw.cancel, its task work callback gets
  IO_URING_F_TASK_DEAD in issue_flags instead. It has no io->task and no
  __ublk_fetch() either: there, ublk_mark_io_ready() captures the wrong
  task in ubq->ubq_daemon. ]

Fixes: 3421c7f68bba ("ublk: make sure io cmd handled in submitter task context")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260501112312.947327-1-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 1deaf88260bc..e455af5a5c16 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2023,8 +2023,10 @@ static inline int ublk_ch_uring_cmd_local(struct io_uring_cmd *cmd,
 static void ublk_ch_uring_cmd_cb(struct io_uring_cmd *cmd,
 		unsigned int issue_flags)
 {
-	int ret = ublk_ch_uring_cmd_local(cmd, issue_flags);
+	int ret = -ECANCELED;
 
+	if (!(issue_flags & IO_URING_F_TASK_DEAD))
+		ret = ublk_ch_uring_cmd_local(cmd, issue_flags);
 	if (ret != -EIOCBQUEUED)
 		io_uring_cmd_done(cmd, ret, 0, issue_flags);
 }
-- 
2.56.1

