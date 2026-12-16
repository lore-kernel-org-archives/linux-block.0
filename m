Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797382287;
	b=JsfI1ynPkAhw5lgaHcUJud+4Wfw/4KJ8/cMC2PTxPLxELANmH8MMbAyouTkRxsec9RI+
	 mznpqqlPt3s5BXmR3buEvG8zizQoCKpY9iJifEWUmIjBCtwQivaSMwL/luiA5sNisCXlz
	 I6f27JcBkERl115hitx9Rx2FGPowUwwkpgFkvlDEzuW6aBm+dCaa6fPaTNpNSIfimR2A7
	 SAWu1NbWrpkOLQ+dNGH0avroUXypDxXhZFTIRcRvH9V09pVf/hZjo3ZYZM7t6VsvrqxZb
	 jqqv1tDDxqR6vXPLdFLky6vNCWm4ZM4BS2ZarLjlIVs1Vmv9PuZ+5fJWjRhW8CaSWNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
	b=0QuCiYZ0HBo5oP3KqOg+ufle3SSZDMnIKqd82atgtgQXUQ+wZ0Kw7ERnszs6Cs0viS2c
	 9k7GYsHu543fksyCxQQmZmCXa2vGFP0abNtIe17JfctRFc+V4peWZGmT5iLfCap12Ugp3
	 KxLAXVaYe3xy7BJ57hja//OaTlxheaRV59zMMdpVEw6im76eb9OWHxBFUuKT7dJpeOboc
	 G896iVrrdI3bsVo9rJGZ0fEI0/33ULy6AQVO+PWYLYj1xmeMmH9BqPszxueWJZ9JNxEs+
	 zw6wTAFGFs3caU1p7lJk5B2U4gsZMz1uF3Em9SVy25IsnsYyRuUKRhHakkebaMlnEcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpjJUQw2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3CC606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 00:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpjJUQw2
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4b190cdc9feso919763b6e.0
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 16:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797382286; cv=none;
        d=google.com; s=arc-20260327;
        b=VRmQCMmOwHOeud136LkhAIo0epcmNKtRGdWeKwJS8sfNRPgdtGu2XB99nFICK90DzV
         OpPcKvmYcN4y04wx1iaobGTsvwpsuds0PKeJCG9NzCvT8tRh0iqYdgU87uJ8ObVJmpsJ
         AvDBsaYtSKu9KA4y9a3mcC3zhH68Ub8PYPVghrJQphs+m5VN2Sodlgu2gOX2PGFacGjH
         UYgL4Gc16CR76UD+WuH0SlxYLOcs9smBQkUTKulNprsm7BxsLz1IuTM4Oaf+38TzR94k
         4vQLAKT1sNgypHbUksgQ+zkYZ0da4XKuyLmTHmK+ua5fMfK7A2Ptbt39GRqWEvrFJag3
         3rAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
        fh=26T/Snqri9cXfqdZpPt0z45fjo9mwH7XBVwN6OeP/sU=;
        b=Yi//3dWPnfZzT+6WGMfG5qQJuLtN95u/kdBpHT77/8VwJfFxA/86VJWxCLCQPRnt6W
         KXJHgvbqFiE50paUFUJx+i7xhBLOufUurUObidfzRb55RZzk82wwYy5Km51myZ0wo66f
         dFO1XVg9/FWfiywjrYeo4eg29q/30Ztjriz2lt4lk/otzB0STEBJVRrmm75jeiB3QiPg
         5/V1bGUa5p0G8IlQ0sqqcMUjZ3ZsEgvrqm7daPKxOyMhEMRPLw+13UzReExIlpgVocjX
         ZcecCC72ZIIM+RZYws5tRZG5L97y++yS6NZpcvWkO0Tbke1bIamzZcbUWKBdoFScgSKj
         7QKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382286; x=1797987086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
        b=DpjJUQw2/tSXJ9Z8yFx9qRk04G5Tc3wh+gZFx17MAmu7aWahHsfnZa1T4rpiAoQdbI
         bn4j63FvNzEgeg9dBvmemwxGFBlgi87V8StW8t7647UQyGa1KeJDaV6uFMbz3ozWqdvf
         VC7v6B7b+USua9QdwKCNu4fxoRcHb9OcZZ/4yk344FqmRh9wANZFhZ9vX08cyXDId+no
         iVnInZ+GrK278xoCt7oYOblmuK71u6avDQlUHRlg4XP8i6W2xzx/Ybve8Ppa9J2S6dV0
         /hw00qpp++fq8M64uQS/w1sXlkvVfKtvIkKfxEUbGehYksBKGMFp0nDGJRAsAszK0Wx2
         55CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382286; x=1797987086;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7q93dmkVVgW4V50PCqmT/7BZTA7jY9JbRXxfH9YyRQ=;
        b=UXYIenV2KFsVD+5q7uN4fq4iK3Jp3ys1TNjfGlDJ+6/otwalvpFZ9E5L7AUxdVFZPT
         jjEYDOUDkjA/AltmTKScaqLSbQ9Jtp1hJyGBklN012Um+KFs3IgKsNkdDciEL+sTcPoL
         DzpdkoCFXzMoxEYmEBJ3L1oMlMR94AreR9NBaZJLtx6e8Q367lWmBMon0BKWmtplRcye
         bJVvYfG72N45fI7agWk0uJV4jf4DgvaEVNtMSC73BNaje7W9vS9pfwDsFVi3vzXyFCWO
         UwgmIghseUS8x9acNYR+wa+FriDTz5KfUBUY1vBQ9gW1G1UW67B96LeDUalgc8NYtOI2
         rFZg==
X-Gm-Message-State: AB4q+uEemgcuojVVLiWc1hlOKNTgs6yKHf23meqj3myuctD3223z/ofJ
	LCk9mdj54Y5Ysa5udCLKRkRPdH9nMhSCjYED/fdklzewFurMpkEzqadqRNRm3rqmVj+2408ey5b
	u/yhax3qj8L/rOG5ktw7hKz3p/2c5iBo=
X-Gm-Gg: AZFdTZeJyekTld6qElQsg79SycE1r/jVBad2lhbk4FpEZ5biCbUSKJ1AON/K2LfuHUW
	6ABwjorqLKF72btDfCvbKdIN9KT+iAvbrRFJHV35xvzTs69sA3QQ7qtXBtNYOLj/wTjZlv7Uvf9
	JebdiTJBoKx9YCPLsxSXjA3GSEB6Rt1fVwAD5RjvpShUhkgZSw/WoIDWxKPcNFLLmSTmaE4AA+u
	caSv+f2RgJcJOl9hR6kYfMxZDqOrkxW4BXlgzatMlHqX8T/9CEdPDpntxEdlIUU1QY9XzYbVv/u
	DPDXYn/J8Za9BHsxmYDZ2fLdu5b7Y18E/ab+tUeeJ82DcnmNClRbwz1l0g7ilQXfrkDJiKbaZc1
	nuiVyvt17f6MBj9cAW4KGKafDqnIQqcW7sZQmS4Hc9zMHbpvpiwoMbyWuHJfejIDO9pDGqDhI51
	uKu+UofwXxiMgxnfCLfaQP7sscc2y5YRjexoLZ8dlDADFQR0o6KXHQu4TUvY/bNLZYjqqVlKWDY
	nPWnh6S+e0ZQpqFqcc/DC0h
X-Received: by 2002:a05:6808:c210:b0:53b:87e5:8c9b with SMTP id
 5614622812f47-581f1fc9c7fmr1602584b6e.61.1797382286194; Tue, 15 Dec 2026
 16:51:26 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209044821.1293652-1-tom.leiming@gmail.com>
In-Reply-To: <20261209044821.1293652-1-tom.leiming@gmail.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Wed, 16 Dec 2026 01:51:20 +0100
X-Gm-Features: Aa3M54ouGcYak3W4IhxWKIGE_Q2BVNZm2_Jd_P9eSXzWX1bnWh2pwPlUaVq7D40
Message-ID: <CACVXFVOuOu7WaqM9E8Ls9gKOLunKYvV=kysoRpQjb-kaa06a0w@mail.gmail.com>
Subject: Re: [PATCH V2 0/4] ublk: support logical block size bigger than PAGE_SIZE
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Caleb Sander Mateos <csander@purestorage.com>, 
	Yoav Cohen <yoav@nvidia.com>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:48=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> From: Ming Lei <ming.lei@clyso.com>
>
> Hi Jens,
>
> The block layer has supported logical block size bigger than PAGE_SIZE
> since v6.15, up to 64K if the kernel is built with transparent hugepage,
> but ublk still rejects logical_bs_shift > PAGE_SHIFT.
>
> Patches 1-2 are Yoav's "ublk: honor rq_affinity on request completion"
> V4[1], which takes feature bit 21 and hasn't landed yet. They are
> included here so that both feature flags are allocated in order. Patch 1
> is rebased over the short completion fixes and the quiesce cancel
> change, without any change to the lines it adds or removes.
>
> Patch 3 follows the block layer limit, makes sure that max_sectors
> covers both one page and one logical block, and adds the read-only
> feature flag UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the
> limit is followed before setting parameters.
>
> Patch 4 covers the logical block size limits in the SET_PARAMS selftest,
> and teaches 'kublk features' about the new flag.
>
> The series is on top of "ublk: fix completion of short READ/WRITE" V4.
>
> V2:
>         - include Yoav's rq_affinity patches and move
>           UBLK_F_LARGE_BLOCK_SIZE to bit 22, since bit 21 is used by
>           UBLK_F_SUPPORT_RQ_AFFINITY (Caleb Sander Mateos)
>         - fold the two max_sectors checks into one in patch 3 (Caleb
>           Sander Mateos). The PAGE_SECTORS floor can't be dropped:
>           logical_bs_shift may be as small as 9, and then max_sectors
>           less than PAGE_SECTORS triggers the WARN_ON_ONCE() on
>           max_hw_sectors in blk_validate_limits()
>         - cover max_sectors smaller than one page in patch 4

Hello Jens,

Can you merge this patchset if you are fine?

Thanks,
Ming
