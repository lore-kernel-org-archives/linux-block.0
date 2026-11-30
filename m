Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075011;
	b=b/JAbEM+eJL/fnsrfiecnVD97j6ZSRlvuDMiecejxoib5e8i4UCNzyfOakwbFENTAp+D
	 ZmjECCxWT2ytNQtd+TlkACEVlmP43CGv7bEgqQBbbU6RUKOkOQahF5qDYw0ywvk4S6dIf
	 zNev5yiBiB8d/tbcw2ttwVU5Mjtqu0beJrVujk0o0pp+ybpK/DTMRhiWHS/JLeyadeUbg
	 S5wIAr7kc6fxwtZ1d+e/5qp8U43J1LwFmBS7G5xHfUHG55+sPnhox1linaLNocZKyoUd0
	 JRFW90RxJt7jVEguVUjL5ovFAlWkuDrDACo26iAEDWMA2Cki+hqtHikQ/R8lo5VxNEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
	b=Y7iegETdMNqEDxyPobC/GbgFNliFrHQu0INYGHsWHPUbDGBEc0XE1Tlh/SQiT6r+S0cK
	 MvsfG7vNQlQwES3kKqqEvZwRA/uWUdx3F7hMKbSMnxavm9eD9mpKZTOhlPC8rjEfV3T2L
	 N6vU1m5u1/2M3Hn4Wi/Ej8aR7EAB0T/wrIikTDKO14OtzanpV/00LIBz9sNFi1o+gKHnH
	 mlOJA54hdyvb+yVXxfA6e2lBzdp7lMpuFhFzgJQtcJqxVh2PfzBUhLoAXmfPoxtCd61A8
	 uijCvu8kwP4kMPzd9AWThfEGsN9sMJrYe3QzA9t9ph0AVU1cwmWXonUMY/MZLa3slFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="I5/FKsJT";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D480F606A325
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 21:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D480F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=I5/FKsJT
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde7e8abf9cso4316794a12.0
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 13:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796075010; x=1796679810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
        b=I5/FKsJTSx3chGPiL7zQEoQa8kEBriZaqX8v/cP7rBgJKs4WWh/t8i+e7GEPjjOoD2
         OV7puou+QbEZ/W5VqO9V35VtfU5l3inftj49DnO0wjUyiIenfDtVs+VXHJHAAu57HqaP
         YxlVuMbOePJxLZyYUMeBHhfTwEJpzuFwGQIIPBGWJpOxgTXFOuBFdqXppy2Z9hsf/+r0
         XD1lmQ7DdZy+hJE9ncSoNFnJUPTqd0pnxPocGwQraA5fYV17N1iJijd/sDJn5EThtANT
         53AfQuSPU1DRDix4Q7O+NSPdR79gkyaE6w5F8H1bnjiQU9y64QS6z2569HTKdb2+iuwH
         tMdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075010; x=1796679810;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lACp9EnxuJSS4LpCp5NQVS0hxXEh6GFRAjqYopf7G30=;
        b=VfI39UpbRmlsCqDXtEXP9a2g6Iif90RAhfWd2Vv7VDNfUHXFF71C/XO8rKozhvCk28
         8GTD3jYA3rg6SSF5J9Oc9NeGJ20L56rdi2VtiE9AL7BvGoq/627Sn2uFK2JJ6PPOEDdx
         aM7e5srJDGW1vMOY70O/P4Gpnu0Va3+610BUqEFW/BMl+XO7pqkBp6WRxZiLSoXmB3xw
         AbgWyZ6ZDsy0tK/qZoKp7YkLP/JT48Yhi7U8lBznVc0ORZIqbaO9A8crMCBOzR6Yjrlm
         KLTPrHxOCgj3qRrK9IDsjXwMpCwMFgCzVdpD/5sYVASufJpvyABftmQq59zZhGFkaYQE
         VV+A==
X-Forwarded-Encrypted: i=1; AL+hErHU8IBTo3Qg1Bmjr/mifhdZRF4ksMMf7S1tPy403nM0pQjLTxKx1Hv0zDhAlGNsKF2VNC8dmUS12YY/6A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/XbnDjj/8YIbSDnH8WOxZASLIcMyJEIVr8TlrH5kJfajSgrixd
	OdixIS8t9Fe+C4r2cb06l2KWghV8BSi9UMjquOaFpAfO8OJMICITl+0A0ItIVWJHtsI=
X-Gm-Gg: AZFdTZfncpSqkNH9zRWO+Fp+lH1ksYdwLOBxXNHc0jv8OGX3Wf3zNxp7+JsHoKk7hX3
	3cHMkaUhIFReMcLGEdGvoxnjzFEpggm6svnHfeZcx/9zSy84ZKqJB0B48v59LWUfEnpqJ9TD0yF
	PaEexrhAaHlcLFO1Q9pD8eovi900AyAxfe3Suxo0VD+gw5kqQdbwl+NwFzwuqhc1rl45R1uBpQr
	tLPbC0plfTFFJKgrx6MFSs4jHAfRhuY9IO1oEIuYt5ZuCYUKvBQsqK4a3Pb6sueiQpNKeJa3V1X
	iG/7uxBor8qQhkMPw91mAuRulSiOZuqSMd9pbclYkDkxLH3TGRyYh57cgdAOItnWrikkWI5RKoQ
	kTCoQN2j+2UgvJRs4C470g8QJ39MXJ61YVGnzfuzz3fvw5r9mM2zPRy7GmLvMbKR3KuuHMnsR+2
	w96bIXZNvrmyZV1PHusZWoV8jdjkJWHiAw4lHZn8EWPvpujfSj/szhuUdj8rsxRlG0Ft7QHpR6H
	uolD7DcuKd0XRMKKPBfYUqUpuCEjoKsVgOqPNK0kAOUJoUljaBXtm+jn/dFSuAiI1TwiYB6ruRm
	BARjbyXnAEP0qpMVdPZ52nkK0kB7ZnGZKk4yg83ciOLRRj7XaspPvJkxN4/yzgQ6hS6taDpjBOD
	ltiVpSqjAkYs5mTegGH9QGbi0eLzc1XyHXD+yjtNCn1/UpIGU
X-Received: by 2002:a17:90b:3890:b0:3aa:548f:eb77 with SMTP id 98e67ed59e1d1-3b41c97deecmr35812359a91.56.1796075010048;
        Mon, 30 Nov 2026 13:43:30 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm57005095a91.16.2026.11.30.13.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:43:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 Sagi Grimberg <sagi@grimberg.me>, Daniel Wagner <dwagner@suse.de>
Cc: Ming Lei <ming.lei@redhat.com>, Surabhi Gogte <sgogte@purestorage.com>, 
 Hannes Reinecke <hare@kernel.org>, Nilay Shroff <nilay@linux.ibm.com>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Aaron Tomlin <atomlin@atomlin.com>, Maurizio Lombardi <mlombard@redhat.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-block@vger.kernel.org, linux-nvme@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
References: <20261103-nvme-fabrics-isolcpu-v2-1-95ec70d58254@suse.de>
Subject: Re: [PATCH v2] blk-mq: use a housekeeping CPU for passthrough
 requests on isolated hctxs
Message-Id: <179607500864.43895.235459508957592030.b4-ty@b4>
Date: Mon, 30 Nov 2026 14:43:28 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Tue, 03 Nov 2026 15:57:22 +0100, Daniel Wagner wrote:
> blk_mq_alloc_request_hctx uses the first online CPU in hctx->cpumask to
> select the software context for a request.
> 
> Since commit a46c27026da1 ("blk-mq: don't schedule block kworker on
> isolated CPUs"), hctx->cpumask excludes isolated CPUs. If a hardware
> context is mapped only to isolated CPUs, the mask is empty and
> blk_mq_alloc_request_hctx fails with -EXDEV.
> 
> [...]

Applied, thanks!

[1/1] blk-mq: use a housekeeping CPU for passthrough requests on isolated hctxs
      commit: 38f76ad44f86d3d70262ebb2777eac459808638b

Best regards,
-- 
Jens Axboe



