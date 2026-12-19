Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722252;
	b=FjqpWgl82MxkCLxhbJ5OkEsBv0a9Yri+FVILLheKnSu06LslQ/pNrX+4aPrtFPZtTtQR
	 3gGBl0eEVAJu1fYvj1rvTBNg9GhHWfJ9V8hezwvxoMpeuU8x6YomRzdAfiZb6WZcpbnNF
	 U6NExNkaAZQ8U8JBmdxHsBSp77vRoIkMD39en7ubaWvHqjZKmecdoJ2ZhmHXhAgI7VwvE
	 iwrJGvPgyOjrh9+mWCALuNjVaMXfqNRpKn3buvbfaFOLKSJD5XXIiySqxm1FI4I7UYV7v
	 cMrZRKynzJXrxLb2qsZ/VFTg+FPBhJmxGEdRRZJ3mrPxgAueNspc/TTY7ZSBzgP0ijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KdZ9W2/9NiL9nPDEiPtt6661bLWIUhrKn1oIqR5+dYQ=;
	b=0J1FPr9H5GcRNp6VsyRAkEXsB9cs6oBvyGRI8xDh4YpmDk3ZsxpUriCjG97x+rfUMO6u
	 Id4dA2J4/sPeGc4m6v+r1QeoEfRjLE2JrXjotmWcs4Z1O5wFATqCjdsKQ7AdnGATcjIhH
	 ojYajKssT0hJP9ROt2hYawzFyq7vlDNTATsYGKLtSgCGP9XVeKN6KzfphleLhh4FgttId
	 epNQnbn0YuYyY/QfVuDk1PXTBR7+omr9fVUH9cskwyzNj9qmZ4BP/0iCGPnpCCPQMgTZ3
	 kA/jH4PZZIcijw5a2ljhz/f5jm/dSdq84f2cNUD7It49afNzP2ZZ4tUIgxG/BBkII1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6zjJt7K;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBA8606A33A
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 23:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBA8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6zjJt7K
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56074c14164so2796521cf.0
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 15:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797722251; x=1798327051; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KdZ9W2/9NiL9nPDEiPtt6661bLWIUhrKn1oIqR5+dYQ=;
        b=F6zjJt7KrsO62pvX/105AwYS3vZZUTdJR7QnAA+X9VUid9IsE0UKD8W9lAjz+GcN/5
         /myOR+aQqs3+7RYkdkPskWSlamySMNSQGqpKcu9y92mm98VPLOiFI5NAM0Td6b7ZkX6l
         hjnOorMCa/wRc2w5j7Un4ffoy7slx/4E87q+5qZ0ZuDodqqEnx7G10W8e7oS37Dc0PbV
         KbTXVXSAj9u3NBJk664R8CyRn64zeMbANjRY7g30zpTZzPCJ7egL8SoUPcVcOo5IpfzS
         IN/WI+6OcVBtdjlaJ0M+qWXeVGNu7Wykr9jd/uQxDRluJXs1CpaER/dLmEzFYym6335o
         S3Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722251; x=1798327051;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdZ9W2/9NiL9nPDEiPtt6661bLWIUhrKn1oIqR5+dYQ=;
        b=siy5saqByPG9a+B+bAGpDa9INgGqVcuKPZ2Xu1RzuYk29T+dICzEpNnAV3ZqyXboTc
         wHUaDEBsQzOLK6F8SsHbi9neCQXnJ7wQUbAFEt+g0Gxy314TIxOCpbB4gvBJPo7HRQWG
         s+aLmDse6oru0Zeaw4U8Uajr4twMqvZu9zInAoVJxfgolIATec7Kzwh/1mRDRPUFxZPH
         mGOsW4OlIYygFxiM1QftppJRSivKlqnZ2rypQ0nGfuRHkK2Ud61tsFrVudOS1R6uAWk6
         LXEt70RzlRgGOBzHyZl2lJu234q8S5/hWRPluU2yxrKRSfKUw6Nb5K7Hde/HmX1ffWgV
         cx6A==
X-Forwarded-Encrypted: i=1; AL+hErHiw04XUUVMv5vO1SjO17QyMfWbIuoggEnpbvwR8VTrMePO32klbUGcfnuMfn+godOY4pSueEu6IlHb0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpmw0qnvIjfzOe9SsbNQWV8ExMyStXYksjG3nakSJREgLprIDl
	KYkLzs26R2DYtxR+02/0/D+ClgeoZOvl93Y+XEKRoyf7IesABVLc1YiC
X-Gm-Gg: AZFdTZfVB9YzDxefh0yHr6ZyntzCeOUpfCNRWzGj80uQzlPzty7u7g0sPckiI9Ihfgf
	Aazlyylspj9QhjkYE1W85Auid6hea6VnH4c5zTOvhe5A4HSu0wJTAvIuU9le8U0wr5SPhIecYit
	rhM1SelBhLwKkWaWwqNl3G2teBdq2ru9FWNiRwio6jrLZdQPRPqqvDrp8Uwwi7CJfaQFXV1VY/4
	2k2e7ICrHhxosi/lzp+bylxmqoFH/GWLafP9xNIj/GZJWkOLRBRnmF/BljT1cOJRkW62ZvRIOkI
	sWEBu4LjwCQ9A2evlV7/0Ykhcx9xqTl0iz7tyjxJ0jUPMm9JySWozelb5sk7samV7VsgLthgoww
	n0zt4m8gNHFR1kJvJuPuLR/pglfFDQQOrjbTcjFbyrvrHIFK0PT7xBo4dUplCFrw/MDaDlkGH5j
	kuEYd5P11VHnNUrMxVM+nE+JHvLf63TcFfVpBXr/ZdzUKsfBb1Fo6z3RHvytpsGN4syveWDqlME
	ERGA1fp64kdRk7wV2M3QnEL0uY6uHxY/IIWQ0IOXd46SK20fCYbC3+B5eIR61mJpTX57rKsBdXE
	O8au66D6nx0VfpaLANx6uslcAmAhtJCqjaQ0ijoM2CRwlQ7GB5xdveS+qcmWtIjJvNT/yIRYdZ1
	As2pEVUfPHEFGykSRJoXT7UWazg==
X-Received: by 2002:a05:622a:1901:b0:560:2bdb:191 with SMTP id d75a77b69052e-5606a69476fmr47994261cf.67.1797722250425;
        Sat, 19 Dec 2026 15:17:30 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92484c67a98sm1064666d6.43.2026.12.19.15.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:17:30 -0800 (PST)
Date: Sun, 20 Dec 2026 02:17:27 +0300
Message-ID: <3ad24a08cc810be1326ad6ed198f9546.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: BC <bencouriel@mail.com>, linux-block@vger.kernel.org
Cc: regressions@lists.linux.dev, Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>, Christoph Hellwig <hch@lst.de>
Subject: Re: [BUG] 7.3-rc6: GPF in __blk_mq_do_dispatch_sched - kyber returns
 entry from empty khd->rqs list
In-Reply-To: <58cade69-419a-45bb-8a81-01c080dd25ab@mail.com>
References: <58cade69-419a-45bb-8a81-01c080dd25ab@mail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Sat, 10 Oct 2026 18:44:21 +1100, BC <bencouriel@mail.com> wrote:
> I hit a general protection fault in the blk-mq dispatch path with the kyber
> scheduler on 7.3-rc6 ...
>
> Decoding the registers:
>   RDI = ffff8a2843ebe800     struct kyber_hctx_data *khd (khd->lock)
>   RDX = ffff8a2843ebe818     &khd->rqs[KYBER_WRITE]
>   R09 = ffff8a2843ebe7d0     rq = list_first_entry(&khd->rqs[1]) on an EMPTY list
>                              (rqs - offsetof(struct request, queuelist))
>   RAX = cccccccccccccccc     rq->q, read from the slub red zone before khd

Hi BC,

I have been investigating your Kyber crash report.  I reproduced the same
fault signature on master at f9a8dc781b30 in QEMU with a local test hook
that forces an out-of-depth bit in a depth-1 kcq_map; ordinary I/O
stress did not reproduce it, and I have not established how that state is
reached in normal operation.  I am looking at a possible defensive fix,
but first I would like to confirm the state at the crash.

Since you kept the vmcore and offered to run crash(8), could you look at
the failing write queue?  The register decode and the attached dmesg agree
with the crash site you identified: with 16 default hardware queues and 16
CPUs the default map likely gives each hctx nr_ctx == 1 and each kcq_map
sbitmap depth 1.  A kcq_map bit set for an index outside that depth (or a
set bit whose kcq list is empty) would make sbitmap_any_bit_set() true
while kyber_flush_busy_kcqs() moves nothing; list_first_entry(&khd->rqs[1])
would then return a bogus request pointer, the empty list head minus
offsetof(struct request, queuelist) -- an address in the SLUB red zone
just before khd (0xffff8a2843ebe7d0 in your dump) -- and the next rq->q
dereference reads the 0xcc poison.

The key datum is the measured kcq_map depth and the raw write-domain
word.  If the reported kcq_map[1].depth is 1, any surviving bit above
bit 0 in word & ~cleared is out of range.  A zero word (or a cleared
bit 0) is also compatible with an in-range bit 0 whose list was empty:
kyber_flush_busy_kcqs() clears bit 0 even when it splices an empty list,
and the snapshot can differ from what dispatch saw because khd->lock was
released before the fault.

At the crash, RDI was khd = 0xffff8a2843ebe800 and RDX was
&khd->rqs[KYBER_WRITE] = 0xffff8a2843ebe818.  If the vmcore debuginfo has
the kyber struct types, could you run:

  crash> struct kyber_hctx_data 0xffff8a2843ebe800
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->cur_domain
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->batching
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcq_map[1]
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcq_map[1].map[0].word
  crash> p -x ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcq_map[1].map[0].cleared
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->rqs[1]
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcqs[0].rq_list[1]
  crash> p &((struct kyber_hctx_data *)0xffff8a2843ebe800)->kcqs[0].rq_list[1]
  crash> p ((struct kyber_hctx_data *)0xffff8a2843ebe800)->domain_wait[1].wait.private
  crash> struct blk_mq_hw_ctx.nr_ctx <domain_wait[1].wait.private value>

The struct dump and the p commands above cover the other rqs[] heads and
the write-domain kcqs[0].rq_list[1] head; for an empty list both links
should equal the address of that head.  The domain_wait[1].wait.private
pointer is the hctx; its nr_ctx confirms the depth (map metadata is also
in kcq_map[1] above).

If those types are not in the vmcore/debuginfo, a few raw reads are enough.
If the build layout matches your register decode (rqs at khd+0x08, kcqs at
khd+0x50), the write-domain sbitmap map pointer is at khd+0x88:

  crash> rd -64 0xffff8a2843ebe888 1
  crash> rd -64 0xffff8a2843ebe818 2
  crash> rd -64 <map pointer from the first read> 1

The first read gives the map pointer, the second shows the two rqs[1]
links, and the last is the raw bitmap word.  Please also include the
cleared word if you can verify its offset in struct sbitmap_word.  A
partial answer is useful if some commands cannot be run.  Please redact
any sensitive information before replying to the public list.

One other question: that kernel had "a few local non-block patches"; did
any of them touch the allocator, memory layout, or the kyber/blk-mq paths?
Also, do you happen to know the last kernel version on which this workload
ran without hitting the issue?

Thanks,
Nikolai
