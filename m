Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163622;
	b=E89KCkXPZri1u0FvkxZsvog5R9M/tIZQzTQrUucQDzlbtYGf1t0Zl5N74wo2khM0IAXV
	 S1rckeiHMnD9cLERxS7R1LCpJOB3osF0rn42m8eK2ZTDlsl3BxNjk8tWs0uNrguRjsQUZ
	 XooDHXsn9d3YZ645eOkg9JriMB5r/u/SP4o/Ichw8Fesw4wfzLE0eVQTUmUoRXU5zlCfx
	 rveHhbrCRSnZyXskgCnKS7d+KnrwlrLE12K2QqKRK3bwrmCsQOANvoys9YF+HNt3BWv1i
	 ewygFrWj59n9NdjWiAQlxET9O6jjGMBhJKZrk0R4yYynp/IB27ayb351MHVYSSH7/eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HTRqpd/9c5/dmZn6UW2aNTzixHvUQOuUwI5ET1qel0g=;
	b=bejugDDrhAIMXH+kEiXRcvk/7IDwJq+Aad/RB5F3lq111lc5WtDwRLrCpuG0iJwQpInI
	 n7pTnTf+l6laMuHxTKUrzrZlxYDCJ+0UcYq99o9JTxLU0LhcT9k3gEUNFg2KLtvYhSXQ+
	 7SXJMg/vROI06ffUEE70KPGp1KW8RamOG17TLCGAHhFVtIGvYyRKHrfZVECS0QfFg622R
	 UyG5Ttis0NWoApPjnfelccFjmZgRKFjI6q5RhOwOb7zht2b6Tk5FoS5FE4IIGVmBDJETD
	 Z01F/MNPDD6TqLCKEHNSLcwY5oemUAK0YiHjaeAoOzHSivaBYrZP9m5S6e9UkX1OoAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh624BoM;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C75606A327
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 12:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C75606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh624BoM
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71c5c210994so342653eaf.0
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 04:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797163620; x=1797768420; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HTRqpd/9c5/dmZn6UW2aNTzixHvUQOuUwI5ET1qel0g=;
        b=Yh624BoMxse7KbWxzWmiIiIlYd4wkaxrl5REVsrJHhts7cMpTCe91LaD6Qq0ysnz9z
         SEqRYOhj6tUG2SmWBJ8piv2XSDv3blO2wgBUiefQmovbIxCaic2D8Iq1uv9HMZ3cv5mB
         Pl2fX4RQyc8U15wfUG/EPwzslDBRmF4iC89+OnfzafjzwjVrBcpe9ssap2+z7zB+SGsK
         YddQ7ETrjAGFdXKEcEYsYPPO7EJTRtwebbu+XY3HftJRcxg5jPVNKjvipKuG0Lv4Zogd
         W5jHp4byUZk+xGUEEupUbD5tCwgYGYRJRtbjxfrXOSL+wXORoM+BUFUeb7WmA8Bg7tyz
         0Chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163620; x=1797768420;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HTRqpd/9c5/dmZn6UW2aNTzixHvUQOuUwI5ET1qel0g=;
        b=2VsxZAXDL9mxmyXXC4jldhkGfaPIgiWZ6W9cQiQcYAicrgC/fIKi0+Jl63awZS1SRl
         XVcZA7vzzZyCedncXXijdCEAilq8CRO3BmXj1hnWWok+uwWJab12omEHF+P2OWPWLB+W
         GtlLGui3E4pZ19AI11vHoWTXC6qXDBKEHqjAjv0oM/cJ4k/bl8BTa44C420jiVHpWzBL
         m2ZzQpPCpwvKAJNqPvelbqsqJxIsoOQEKw1u2HqzVAl+pBMx1GK5LI0ZBhILs77XJeCn
         UKo5PllaWkvI6IBrTt+l55+Ty67kC/FgtU8jQSCDRDrEEIHAAr5N/HAd+fxKutAMc1Ry
         I33Q==
X-Forwarded-Encrypted: i=1; AL+hErFT4I1gxFdylVr44C0NCHhCDE4/90hedOiGRumFrrl2hGZETj1cnSphxMLcZM2qIdwDl6gBDtaopbx+0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z84iieXHXD837y6FxfPpzmv5EPcXNh/jrewd14IA9JDHMTW8x4j
	Y5qXax/gkXY9gMcrTChWJ7Q3921KU/UeA2kM9loUpsH+q5M819UyBLzhZ0WVDKFyqQO6GA==
X-Gm-Gg: AZFdTZdznyjtLaAI+fKBuvAfOnd2Yer36XeUob8B1yYg3IfSCZslkXMHpCdp7/dLdJZ
	MbAPodpNauJORhaMKkVUusL89V7heqL76ji1pcltX85CExUMGyirbHlVIog7rKcW2Nwa4UF+dxt
	LBAmxbfpdAQNmHGWwj3Va2wS9qFiSY/mp3eXwscqyZ6Txtj1O7F3wkbr4Syn+1d80Lb+Lyo50aq
	WvktF7wrnSnDXpPy6UoFg7uu9fNVfkyPd3nULr+bQ5H3uo164rUV8YnMAa1dSMG9rl6zlM/dw6G
	vX6vbGqB8gc8f/EeYBk7xWuz8V+5D0rDvFOVDVz+IUrGv+94FZDWf5/K8CfolApk+bTiFhVd8oU
	R/FcaKYMb1ZmKo4prsaN1KG++KKHBzPB0wGdz+bWURX/OfGSG3WOdbNThi9p8Cc0H+bcM3ehQje
	UCq/WKxEkkrEQhl7t9d7PtqqpGsRvV23aDFAeLN3BJVNH2uKQs+lHtUnMab+ZO4eUqDJewnWtUr
	uO+vU1/6WHnaZcDuhlWmQzPUCuebcDnAwMNyOVUVLBu5q8ZdTrIuWT53aYR9mLyiPsyQmm8guHH
	/gbVvWqB7cDA0u2GOQGpBx2ymMfceYpalBRoV9mSt5Jgn9mQOH1LAsg+ewqqfExnkahN4jNBePy
	wukb7KCe8TLuPgMa1qZXJcjx5UY+XidjTXX+ISClLMZKud7H7qcKiLZ0=
X-Received: by 2002:a05:6820:1c93:b0:71c:2189:a8b with SMTP id 006d021491bc7-71c5fbef6c6mr3816598eaf.32.1797163620546;
        Sun, 13 Dec 2026 04:07:00 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca6a5sm2819922fac.8.2026.12.13.04.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:07:00 -0800 (PST)
Date: Sun, 13 Dec 2026 13:06:53 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ublk: don't return NEED_GET_DATA for shmem zero copy
 writes
Message-ID: <ax6KXbBCvkezCJIq@fedora-laptop>
References: <20261212135407.39d9568643f774ff@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212135407.39d9568643f774ff@gmail.com>

On Sat, Dec 12, 2026 at 08:54:07AM -0500, Peter Graham wrote:
> The server sees a zero copy write with a bogus buffer index and no data
> in its own buffer.

Reproduced with kublk (-t loop --shmem_zc --htlb -g): every zero copy
write fails with -EINVAL. The commit log should also say that the bogus
index may hit a registered buffer, and then the server writes wrong
data silently.

> -	if (ublk_need_get_data(ubq) && ublk_need_map_req(req)) {
> +	if (ublk_need_get_data(ubq) && ublk_need_map_req(req) &&
> +	    !ublk_iod_is_shmem_zc(ubq, req->tag)) {

I'd rather not support UBLK_F_NEED_GET_DATA with UBLK_F_SHMEM_ZC at
all. GET_DATA is kept for backwards compatibility only, and
ublk_ctrl_add_dev() already clears it for the other zero copy modes:

	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;

Fallback writes are then copied to the buffer passed by FETCH_REQ or
COMMIT_AND_FETCH_REQ. Zero copy and fallback writes both pass fio
verify here with this change.

Could you send V2 that way, with a note in the UBLK_F_SHMEM_ZC section
of Documentation/block/ublk.rst?

> A minimal reproducer is available privately to maintainers on request.

Please post it as a selftest if you are fine. One test_shmemzc_* case on loop target
with '-g' and fio verify is enough.

Thanks,
Ming
