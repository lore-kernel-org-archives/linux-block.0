Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422285;
	b=T/njj/X1GZjTRgrSXbGo9ja3R64F21hmba0AZAycZZ+pihrmzBOLXNelzFRpHZ6q5RMQ
	 cxnppYeInK0sjhHDs1dUTAgsr088fdBUa2TRTRJZb9ySlzgRxRnphP/EFLV1K1cmKBoew
	 ULRbg6k37gKwvB0Iz9NhPvVqaKdMUMn8QmsqeAHDMtn8lt8oZO7yN2wZJ495MK1IwUD8g
	 Xz68mzNuz2Fph87aiLRC4Q/3+O2pldcLNo45P2TkbNyIoe6s6DobIqMo11EtyCr5AqW4J
	 xVPpzgqagh8CwcEEfrflsjLlhhYrNtK+nvethJqMhFqErzXLb9sDWZJ2L2ulbNltpgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=DWYdKDo59J0W/OL0SksuhkIUW65F2qgvZXolF3fJvWU=;
	b=iTFswkuOb1BvbdmYIfAT6/fTKAtui4hyfp0AarLVSr1+6oln/rKq+ERGXRWDBzDmJ/7a
	 1/W/VUPgzB18rH2d8HmkmGw8+qnT8AShgaOmeuziIGqZbBzUovW49EEbXEm9NMby31RH/
	 utfkwmBVVknX++3QOQBCzIMA+B7oT4Rhr61T0dP5NQGXRudV16v/EoBsCpUSaWn1fIjQ0
	 uRjrmjF8T0fS2Wbe+8sV/vOLWRlX+i2vBOyuTGK3/3vBDGl/1UEHWAE4w1ESSMSp7+DjF
	 1Hs2/FQ5GhjSMwuZNNf4FyfguHSaCrl1+IuHmy5y0dpxTq5L6sW5d+1KpCQ0sHEL7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=eM6SKIGu;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AD0606A322
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 22:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4AD0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=eM6SKIGu
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jh5LN23Qgzlfvps;
	Fri,  4 Dec 2026 22:11:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796422281; x=1799014282; bh=DWYdK
	Do59J0W/OL0SksuhkIUW65F2qgvZXolF3fJvWU=; b=eM6SKIGup+cSiGCaUf0KJ
	16dzr4OLP6AZcBabaxePD2BxtC2E6hMByQvnZT8guqxjlYil7digDgKm8GK7qmeI
	HrucJidX9kX5VPC3+0Z6nAsbumB1I2eK1WLDzDBJTdFm9/fVEGh5cwoUJnHyoP2d
	fMbnU0KLFy61OXC1+id+Hh/Y/ofVlCsJKlNRjBMi+/xnE1moRm9OQFJnzh2Ke27a
	GsZp7CsYQEuNYgtO4Se3vU8Uw3xLux3tHwg/Dz33Q07bsaEHc0jCoVwCe47vCiKB
	2Nn6oG0AdWBs5tLK//TE63esJSBZfeXg52td6Ve2qxfxG7xF6gMRnvHffrCMOIbM
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id S-dTJApo0Ifp; Fri,  4 Dec 2026 22:11:21 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jh5LK1h3Wzlfvq4;
	Fri,  4 Dec 2026 22:11:21 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Aaron Tomlin <atomlin@atomlin.com>
Subject: [PATCH 3/4] blk-mq: Fix sparse warnings in block_rq_tag_wait
Date: Fri,  4 Dec 2026 14:11:01 -0800
Message-ID: <d74ba2701af349e83ba3f199555dd4aab74c197e.1796422079.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <cover.1796422079.git.bvanassche@acm.org>
References: <cover.1796422079.git.bvanassche@acm.org>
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

Change the type of the alloc_flags parameter of the block_rq_tag_wait
tracepoint from unsigned int to blk_mq_req_flags_t.

blk_mq_get_tag() passes data->flags, which has the __bitwise type
blk_mq_req_flags_t, as the alloc_flags argument, and TP_fast_assign masks
alloc_flags with BLK_MQ_REQ_RESERVED, which also has type
blk_mq_req_flags_t. Declaring alloc_flags as unsigned int causes sparse
type-mismatch warnings at the call site and in the bitwise AND expression=
.

This fixes the following sparse warnings:

./include/trace/events/block.h:244:1: warning: restricted blk_mq_req_flag=
s_t degrades to integer
block/blk-mq-tag.c:195:45: warning: incorrect type in argument 4 (differe=
nt base types)
block/blk-mq-tag.c:195:45:    expected unsigned int alloc_flags
block/blk-mq-tag.c:195:45:    got restricted blk_mq_req_flags_t [usertype=
] flags

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 include/trace/events/block.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/trace/events/block.h b/include/trace/events/block.h
index 9c97a16850b9..32563fac73c0 100644
--- a/include/trace/events/block.h
+++ b/include/trace/events/block.h
@@ -244,7 +244,7 @@ DECLARE_EVENT_CLASS(block_rq,
 TRACE_EVENT(block_rq_tag_wait,
=20
 	TP_PROTO(struct request_queue *q, struct blk_mq_hw_ctx *hctx,
-		 bool is_sched_tag, unsigned int alloc_flags),
+		 bool is_sched_tag, blk_mq_req_flags_t alloc_flags),
=20
 	TP_ARGS(q, hctx, is_sched_tag, alloc_flags),
=20
