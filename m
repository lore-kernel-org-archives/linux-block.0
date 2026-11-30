Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796012316;
	b=FQLmGRgTqmaDRNhnrNTYzNkLEV967nPhD2k9gJXYlvxBalUkn+w3dFw5JV1DXiiwqLjH
	 Ls1ltksLuS2u1H/PGIIA6MYBaJpRG2uCHujVoBfsGxxlcGtERrOzKQHMykOJp7pMyEUPQ
	 SmDqjAURMvFZI22H1txvmLE7uw+mCNa0XhXEWKWuZZgXC3n3RhyrnNmnQlpFNMU7ugUSQ
	 d5hnp/nt2G8ZBA7rSh/g5SIUdIErwF/ITyIvFOtcI4dDmlkNIQn54B8DdwrOuh3A1c4ST
	 EMkzudSDIP+mrfDvzuKi5dHWq0g84KYNHWapiwMwNOs/+vOZ/ZlgnV4C2btj8e+IFRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796012316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
	b=KTNMykDrgGC1p+f/JlbqomWm7XApynZvDlPqq50DOszCuF7JmO/h7n5nhdofPqk1tg/q
	 zhhFlzCL/1ZPceFB92xaRFmBBxUIiicOEqyIGUG4TWCLuubsNeKL/c1M+aJTcaWt2NsLQ
	 rhjDUHtjzgDMeYxmSLAm7vzn4fSDaQlA7Xbsr9XMj5km6zPOtnyQczLuP2CUiEmsYxEh3
	 BrlwpZlEKQVUVTqSoWCI+rW40Sdn5IKnLA4R8qcjcb+3fyGlNVc3T05xlL2Y+wpTxSsrc
	 bDEfznOZ32QForhZAMFkeb2P7UZHR6f9FNeGnblLcCrF5yQcYo28D6TLgfLPAFL/rPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7590F606A32A
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 04:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7590F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJjMSRGA
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso18642846a12.0
        for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 20:18:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796012315; cv=none;
        d=google.com; s=arc-20260327;
        b=aEBzvwTpzUp8jRkx4pp08rhgT6VTKaSx30XDNZU2hk0pJ2DeysqU2OkJFuk63ibas9
         Dgs0Q2PVV98s/3Eb511gIFj+zDfzHcI2FzEnc2NnNUBp8b3MbEAHmSB/6Iy6ipjzA6Hq
         unPnIhU4JsLBnYDdBP/OkEhE3m3p9mA8KoWkSgZnpNtjmCfBNoLi0UwEdKctIBiyBvMx
         R47wQf1pu+RRTEGp/aiVDA9Y2oHncziScpGvhxPMxo4uok7LLq2qMkhrxvga0S8elFKF
         T7OzDHKzBvrfvvZEpDnYVPtN/uv0ofBysq0Mwiw+nSqorx1XbMqgLSWxPHpvQITCfJ5I
         tCJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        fh=7mwdKoUFhzizDSAuArcuFBnKbSbt9UrZJ7i4Rw8VRC8=;
        b=gTXI7306AVfJDq0juiHihXSxsDCEe+eRivI1NZmHp+IFGMuPPo65zCm3I025CX4nTQ
         Gc7uYaQRQsv+WXbP/M2bpBlXmf7QDGyn9g5gisJ1OI3Q8XSga5fssa2EIDRwWG9OGzhH
         NW1LLHlsimBwDZ/8NO8W2t2uc6zLqpvWEFt55PDNqbEM/OOn/Ow8vFrdPVaz2VLdzvuC
         kOyHtcnoYj3HTa7vcmj35+9M/c7akmZWsLr3+RDbipVo2GIDd/uLg5pmbI7EOEbOeezZ
         HEFPEr27/QS83tkUK/weCK1WBU34kRo7Crs3C427eK7D9FS+ZP+41XTw8Di37EeBt1Zf
         Vl3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796012315; x=1796617115; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=HJjMSRGAchwlHoQ+9FWmYCyxA8nOCYQ0TEVngor7h2J40EIz9zMPFdVUlIeATAdWT1
         pXFMlZWdxLJ1pNKYfOmR7TeIfusXsJErWSiSXVZQOVajSg6MyhEbZoZyo1mYuQd4GCXE
         d32rHAwxMmX3PXpw0sA+YqK1TiCKyJFCZzzu0FdbuL+M80s6I9Atccq1A2EUVNop5hWs
         ffwSoI6Y0BqAykxwVg5HxmrxSZnVbV7gYZs+dNAfw3ppREjUKljqKrKdm4WERSzcLF6I
         EFlVpdZNTEKudil/7k6Eq7oj3jYFcqPqd/s1kEYFNGJPrWxlUarJeuJhY2HD2lphTgi5
         uBTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012315; x=1796617115;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=486jormQRuFJVH/mwtC8Ln3TDZmtvTkn1ySUt/eVMpE=;
        b=rZjvxuuKRhiw7z1IKP0JDS/Uhl2mp2IceSmqTjwcHEhBPYcGN5sO4jrpncpieqg2zF
         /aE8X8ylNHs9i6tdAAdfqP1oqcMBchIcrE/UeQPKKtKX+OTsjWiPJmDxCPAqtziKg3AP
         PSgByU2tW+ovKxRw5DYJBVc8nXKHxr+xiOs+IkvTTsRYoUl7L3gmziJZK5ZyM+DqM33H
         wcmA9XU/nTpSPoBCqw4iJRAtXshOPUfTAHJeJ8yHzoJab4hRUIgWt+QHUfL55paKHFnK
         fngcyywK+8Ync6DlMZ3z9FygXoSj01/AEgVcoTFcozj1ZZeix+qI1a5cU2tBD69imMtl
         sn4A==
X-Forwarded-Encrypted: i=1; AL+hErG4c1bO3EE/z8p1O70d3V4nUXlwnrp0O7ULB0FVUshoo+9w7Q/oZBzbu44Q8tNF4XheqAmhMFm1P+OkOw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8S0YcyAU/6QI93hJjzzVWX8hcIRXynHdnvsoLYaS/Rr28cyjcB
	/D/K2cr8ZC8Pu4NoyDr3su7gwKmIZSsYDU35zPQeMabFEF8penhhIkNPmtJG9UezOjhU+Ah/Dv2
	pWauiFXMfsCwTDXsYJd1kNI7/wxuCaQ==
X-Gm-Gg: AZFdTZcwahCDMnm4lsQkbdofhn9GrdT1bfzxjep0jh6RQ7EkTU3aAd4ez2cQYsmE57s
	UwukcL36o/unaZ+1t78xbH1DGTJKDusZeNIITOW/RB39ws2WZ5RGq1XcN0NMNhLu8UHmU6tJ9fn
	M/q3ror5mA8udSWdF/H3HBf15C984UJUqAvYp9eFTkKBYmrstBiwvsTqXDTpy76unGm6xSrA/Fo
	kX5BnraZhTZO5rqeRSqC9JtEvM8SPCuD6WDPdbFkNQT0OkPfDXVZiWs+EDI52jo//LsECce0L4Z
	JlHDQFE79uwAsamoO7RzBKwNRJTcp/eh2rpMK2x9ZKl8kytC8mGTycnpZ1ibI4199rBjr4o9rxB
	YH+MZTriAkivmfLfkZVF2EpXwejoISpSXVLSAFcOdtSLlWeRmvjFpt+amM4T46z4VZT7zsW3VB0
	4StMJQqr4RaK97SDmsTMhVMTiOGqNCJGkkPgQEvpw+xSU0DxC/vBGLs8Q1zerMHTjknZxX
X-Received: by 2002:a05:6402:c88e:20b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bb20b842c4mr8674367a12.5.1796012314542; Sun, 29 Nov 2026
 20:18:34 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261125105614epcas5p4386cb5bb9966904c9ac38382eb6c753c@epcas5p4.samsung.com>
 <20261125105516.2160670-1-anuj20.g@samsung.com>
In-Reply-To: <20261125105516.2160670-1-anuj20.g@samsung.com>
From: Anuj gupta <anuj1072538@gmail.com>
Date: Mon, 30 Nov 2026 09:47:57 +0530
X-Gm-Features: Aa3M54r5nqdgBg54YVIfrF2TakjI8gV7VDikd5hYi2sGXDT3JlecKKyglnXmQBY
Message-ID: <CACzX3AvhUYZ_QbrCsP94HnZikSCZ0Tyh82WB_DZ+tnOSNLipzw@mail.gmail.com>
Subject: Re: [LSF/MM/BPF TOPIC] io_uring dmabuf storage I/O: next steps
To: lsf-pc@lists.linux-foundation.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-nvme@lists.infradead.org, io-uring@vger.kernel.org
Cc: anuj20.g@samsung.com, axboe@kernel.dk, joshi.k@samsung.com, mkp@kernel.org, 
	brauner@kernel.org, jack@suse.cz, viro@zeniv.linux.org.uk, hch@infradead.org, 
	nj.shetty@samsung.com, asml.silence@gmail.com, tushar.gohad@intel.com
Content-Type: text/plain; charset="UTF-8"

+Cc Tushar Gohad
