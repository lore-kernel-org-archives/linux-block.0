Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849440;
	b=C78G/irW4FS5y0Cd7ElQtri8zEHmT+e68mWSDKhZtplv3wtIcjOl6ApMBoRJKzSVXlLR
	 BKfdJLL7IbzAGlkWxWOYrn+IrBzgbMnnDRDTaCywZuvHmeQ/RvCbBL6dZ/ZwKA8ugXd0I
	 LyuQQEj4+uGdgQ9O9jBYJR6eTxpr5UETxCSsucU+W0lBRn/HUXvPG2PVMa1jqG9JghLGx
	 ISvpGG9ct5N6aWeXsQIGQh5alA7vlPEOWpLYfl1Yd4wBFjn3HNsscLxmRQMxAIrHwVbZT
	 baXWTpiZPxKdZ0NeNu/HHlyZ8IwajbrakhE3ZsL65cv8Dlyu/iLVFkbpO/DPNDrl4lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TD4UfvTtNtMMGNLwJjCfpRWJu4maUg/p4GcJSU0YUpw=;
	b=4g4u6LLqegfYl+wH5pFtrTk7W7o7FUTUwVopN4gH3eqERopuciK2GyP6qZRHPMtlIVIP
	 gUCIPRE2uYfqCg85ihd3SrAKDdOYmcoDJqjHlHX0S+l3QWRYItR+mnbj580rOieVNWjHC
	 RjfAw8ZfRm19GZnUKAaaJAnOOhL18rgI8pJt5EyvO28N48lmCYA3oNWu9jiP4fV9nLcfF
	 KBOL/P851jlEy290xJwR7DILiXyCzF4uWZwLKnNlZIOeUGIeq/QYqUydc8U5ewIJrdbK3
	 WJKGJ16mLFtAS9+xpGecsklSkvzAk41m5dp2wyje7ij1ehR+/j6EE7P1JqxHoe+d0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgnOFw3v;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8959606A334
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 10:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8959606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgnOFw3v
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71e022635e7so2149948eaf.2
        for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 02:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797849439; x=1798454239; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TD4UfvTtNtMMGNLwJjCfpRWJu4maUg/p4GcJSU0YUpw=;
        b=bgnOFw3vlj1if7qmfU6hxT0wBmoRmUppow4yBDG/uRcLOIiqrhcbe+ScbqJCZHPkiB
         bR45SyykSNNe7095krbaCqVBeydD94+pntn3XVve3fsrHoIqYEuAWAymr3h/W5yY0fqk
         yoCKMMq6sBteVZ6MxhqewTaoz1TTe6NGVxGqvf/ti/Iz/2MIMz8HB98HIbkyT9JswUEu
         SSIuBi3sc/l9DGruRv48WwMFIzJSVnikBaMRBXhJEX5/BjpuUz+jdT5SmUHk2wuyLNQn
         xJP1QhIYYgCNCR0IrEQJ8jfroeYXccOxSBinbjNGPImLFt6HkblYaiP+Krgj9ruhSWlh
         RM0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849439; x=1798454239;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TD4UfvTtNtMMGNLwJjCfpRWJu4maUg/p4GcJSU0YUpw=;
        b=hft1SYw89yQVe/e+942WOLQDb46ys2bgEMpQWDIgNjE+0TqkAzXz4pmajC+7DWNFB2
         ZXM1zycNWsqDNXHgFZwo8hCzlLVPPnf+fYn4m35DOKrgM8pYQgF+FsQbfSbVwiHSW02f
         CLKqE8bkzsqNAQHWpKKcqtdtGRSbMqjbCOgECx9aot6o1yR3OOXu82vnMuPJmiL8GZZN
         I/XBDYt+4hK+JMrkeNOeHyUENSGGK6i4Pg9EEB1i6VveOEHXyFRCFoadZtTYheU4oDU9
         779y9NnELase57rv0eK5XauHxQmZsKm2Ct4dmEm2GzQYnWwKJ+mFQamCnIeY6ChEEqBt
         7wIQ==
X-Forwarded-Encrypted: i=1; AL+hErHoq810NDXyjbG0/H2yNZnev8TFRnQKytilYQDObwSVUKXxp/GKbto3DMra3GGRe8SOHwbxQRFUVXubuQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmFBClBCn1upga0e9bGoVjSq6lZiMomGV6GAgK6EqEVUZfaUIW
	WSoeEDAfMJLxTKG15kvmQ6SFYnwwsMvh3NuOqp+up8kL4ZmmV406op6T
X-Gm-Gg: AZFdTZcGe2+XC+PU3Ffl+Jykb0TmuYaNVycPNRiunR0LeiJxxdEcmMaKFZ4RCwpPe8s
	gHnE1IVsE4ymtx14PnbSBREJro7JoPXWxdLxkwQPSosQ/AC4X3/dAiH+Q2wVEM4nr130oca62Ui
	ib4Cx1KkpWDKc3WySClyLIVZMngcuzNw2Yo2qP7bvmgARa1Pyaw9TG2rCQwPls3sIOcY36kKhK9
	IIGKFNvakEQW0v6YXAfk+lRzK+44uMNJkZ31k3BCzUmhNa807T5y//TPba82SOIqRK3JBO9dAWK
	0y4N5TUmhg7YEedooc2j/8Z2i9TOF7nvX7dJ04FgKg7vcWgN7aFjd/AB+QNcw8PQNjcLYk31Bu8
	OcsNyHsn9RBT5Q04spydkG7qv0Bw/jhi7OXZNUeFnw1O3HrKXIs7RJKVEbPY7w8yrAbvMfPoFdY
	qZSVbINDO3wlar/GqMOFs+YAKUZ7J+8Opl4MC/Sm1Cuq6LEknspDo59sxUHVcAQk4Sog0bNhrtF
	g9skhdfI2QasuMvHIFZibf5Gw8N8GnZUgDTQ/1qpieWhX0O91vKwzXYDA5Eu9gTEmLOAfIN5Fz2
	bdeobIHPI6ROoTh8VsrCpoS7lhfjlXfHBKgr1si1SrbL22Puer7RvCQ6U9xgdPSUDDJRHSqogmf
	TrtZz3OGcf76RuwElFkhWaFhbtUELd5ZCa/Z2CmZxbofO4QkNazconmju35PimcmM7cymhsmgS6
	kWX0ptF6fiDB8WpRs=
X-Received: by 2002:a05:6820:2d05:b0:727:f320:2109 with SMTP id 006d021491bc7-72ec99b9b52mr4935351eaf.15.1797849438687;
        Mon, 21 Dec 2026 02:37:18 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6b8164fcsm5083548eaf.13.2026.12.21.02.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:37:18 -0800 (PST)
Date: Mon, 21 Dec 2026 11:37:10 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Ferry Meng <mengferry@linux.alibaba.com>
Cc: Shuah Khan <shuah@kernel.org>, linux-block@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] selftests: ublk: fix kublk crash on a missing option
 argument
Message-ID: <aykBVh5icQFRN6H_@fedora-laptop>
References: <20261221080816.43599-1-mengferry@linux.alibaba.com>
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
In-Reply-To: <20261221080816.43599-1-mengferry@linux.alibaba.com>

On Mon, Dec 21, 2026 at 04:08:16PM +0800, Ferry Meng wrote:
> Check optind before dereferencing argv[optind]. Report only the
> offending option to avoid passing a NULL pointer to fprintf().

The fix looks good, and the ublk selftests pass with it.

While you are at it, two more problems are in the same code, both from
the same commit. Could you fix them all?

1) An unknown option followed by a value is accepted silently:

	kublk add -t null --queus 4

returns 0 and creates a device with two queues. main() saves the pair
as target option, but nothing checks it: null and loop have no
->parse_cmd_line(), and the stripe and fault_inject parsers ignore
unknown names. I'd suggest to:

- fail in main() if the target has no ->parse_cmd_line() and
  tgt_argc > 1

- add a '?' case to ublk_stripe_cmd_line() and
  ublk_fault_inject_cmd_line() which exits with failure

2) '--opt=value' eats the next argument:

	kublk add -t stripe --chunk_size=4096 file1 file2

The '?' case always takes argv[optind] as the value, so file1 is
dropped. If argv[optind - 1] contains '=', it can be stored alone
without consuming the next argument; getopt_long() in the target
parser handles that form already.

Please run the whole ublk selftests with 1), since a test passing a
stray option would start to fail.

Thanks,
Ming

-- 
Ming
