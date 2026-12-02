Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208889;
	b=3hfimlazreVROEYGEsxGaNK8zxvIWLcNbtPp3AXyXjObZxlPm6c+X5QJHsm0aVywzvv9
	 vHpNniNoi05ps5JbmGpJE33xPf6ml27qkG70WELX8bOBFBF+4e8PNpBoEEfYeHirgHKC8
	 w3T7TG+2CpLv+Ti4rDTIRfW2dJxI8JjEyXiJhBIW4r+D0hpL4fTCP9Ilo+12Ek4jC5ogq
	 VQzMZ+mAVU/Lzxn0mfpQ22H0WS63dtWOYITfLlrvKHytWwtk/KJRbg/hW8P/bm0YI6BhG
	 NVTAlFdw4zlHorjk4Y1bAnB6hjJWsGjENkYvPki0GyOEUiIj+kbLXcxjVOSpctW7cLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
	b=BLqBpT3LSunCjwPt0FV4u16yE7yNFWkNVvTPd6+kRFh7zfRwfxXWBpY50ij5iEKINVi0
	 RR3BUEVoRokFX6wqVZEYDhvwNAtbXRlN5RT0jTL8YIFn3IsYlZv+V19z/kx5ZeUekLcx2
	 PwqGlZdg0HIsLIBWrcUAm9pNSw1P4L1yjdrGV3EEuVe7RHDUYULsYyEET1HcMv6gLaCmV
	 B9hzHIrVINqH86mLd0uniTKEB/YS4MaiLTjrRAP8aRh9o0+Y1hJvYDPskEbl+1s5U5bWP
	 ZP0gmRSh0DyIGYZX/0/2mYNAvwtQskffDA7YjR60KORD2RdU/1BIYNlNA6Fj5paa+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkTnavX;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA116606A32A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA116606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGkTnavX
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8bef8d4fb90so348617b3a.0
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796208888; x=1796813688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=CGkTnavX9DPQh4fLa8pQO8/HraMJ4Q+sSfgMx1hUcfympI4vOwsDAHWJPhfWyRhFix
         foeD+lKPy3Cw9TbPXvrnKPgi19jBjxgBTq2/1WzNRgaZdb5BEc9TI+Fok5L19LFEG1hq
         xP4ALLDCGwsY/sA9S0bO4j1AJpruN16Qj5muzW1f9E5+AWWPWox/1EXoK+2Q5yFSrDTQ
         WHNw+rVKoIZq1l0ULOFqfjp3rkRhdE3Tg0TRKfjz+nMjoxWghK1eicGHV4QoicqxoYWJ
         IL2W6/ZPlbSkTJUG6Q8f9RC8IiWuDkNASNy6TIfOmVYyS0E0qMBQhZvSkoaKMv6L4pLV
         JRsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208888; x=1796813688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPFtnUgfm3e+G24b6gft8j5C0X0CUHl4metcXIosFHA=;
        b=pcMqPP84TVBNvv5SshX3mFM3ulMk3ckCdRyVCQBya3/SW59yGHrZ0nGwi1qZTQWDSh
         GEzZFEMrn74PsZI5EfeJ6El88ShXJF5DShA8iacSCUcCakIhh1/bjMisWuw8L+VpO0U/
         cLgd9YE1YVxxCCmbGcHFlE0YjtjwO1i2oG/gRCn546/jpGje24HJQ/Xz/EZd6hpayOet
         Pi11+Ljd03yB3hH5pCU7gw7eZM486ZHwdNpLr8nXrfN0xpepERRIBcBpAK1nYw8uusQ6
         SfS9t/M6Rs89f7GwOCJtSlyveGeun51OVUME1sDsfXMSBWBI8wpvgZIFIZNV0Rcg7OpF
         AYrw==
X-Gm-Message-State: APuU4Z9YhsC6vvLE4VKmuaIWRGgf+kRjjxgSQNjWQQ+9o9yb8/L1WYDO
	iVn+CYP59XucmNu/l8aHTdGovDS8WX+TctDXaiOonLBUDcZVJsiYEc99p/C4xy4q+9tpRw==
X-Gm-Gg: AZFdTZfNavCsfk/Hzgjd0kDdXQ0ZUozBFsyQdnCy0l0OOlduax+QOhIVVQARAum1AOj
	a85fnfj/rf4M8Yu/fxm/kT+E8ha0oOeF9+ds9FQUlDZDhknsXVtxeRbOxer1ggQcdua2CDeLPCU
	iDeC75j3S0H2RQehWjj4dp+pX3vz6kwNgqnf/Y+wlg0fTbB3bMRgQznv0bKJYJb+PRQ2v9VdOyB
	YaV0sUwrUJEorgi7lZseTnSjxc8/Y3lhbd/+dXL4Tmhp/HSnzPI7KE3ofYgPt3Cjp+WiCKDjut0
	MWfTSUsyOACyWxUTWVdiDk2tsJefqpftA8YdMoOV7h9vtBCRTorWy55lJvNC5ag8xLXAlqo9KXU
	GsX0GjTAi5h3M7G2lggTsab8LuZuYzaDTOHbv9KL3sCljRQZ7M/hqLdMwQKCyfoRJPTk1bCNGW5
	Nyre43auXhRiCDWQsmQgiLuJL7VYeiJ14xjkYw008ePuw3Nb0HtGX0m+r0AEq/1DsMumyPUWsb/
	cwJFB6NUW3K7F5bHJdU8H5vYt3tJjqltdVHi3voXHy3QsC14sUpoRk+zBheSlpO6i90q0dR9CNd
	fngFfls+BdpczNUefAoMDBrwazOXC16DChxciht+VGHQC0GK5w==
X-Received: by 2002:a05:6a00:198d:b0:8a0:8822:e6b1 with SMTP id d2e1a72fcca58-8c87b9cf815mr62425573b3a.3.1796208887887;
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8db19a1e4d8sm1483288b3a.46.2026.12.02.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:54:47 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Wed,  2 Dec 2026 10:54:43 +0000
Message-ID: <20261202105443.403-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202091517.367-1-junzheyu1@gmail.com>
References: <20261202091517.367-1-junzheyu1@gmail.com>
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

Hello,

Adding the stable and regression tracking lists because the same reproducer also crashes on 6.6.163, 6.1.193, 5.15.226, and 5.10.275.

The reproducer does not crash on 6.12.119, 6.18.65, or 7.4-rc5. Please assess whether a fix or backport is needed for the affected stable/LTS branches.

The original report and reproducer are in the parent message.

Thanks,
Yu Junzhe
