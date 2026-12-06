Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796529339;
	b=F6KSS6bMNYJN3JObu5O5990EBYbHzY/OK0qXNnO62GJyB1VOZPmafBsYnKOfESCfC2ze
	 6nFBbHaRun8K8tDgel5vbJZDe48/duFleC0HbuwqUnske41y+HylQDMESSwfMqK4kuAqD
	 xAUAohKJWfLNJBEbI4gzqSgmFsAxfmqpK19wr7AnIm3o64Upu7FrVkn0eB/6VQwKZNqgq
	 wEoThbIlL979ORD6AKfzF94SiVkGURPVtbQV3ZCZLSVK2CpHqA5tv0zC7p59C4r2AtjRi
	 /qNeLJnF59fo9JD8+HUptuSRhVtZFd80OBRpPBIkSAvTM9twAhG57Cd5X84gnsTHuSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796529339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
	b=cFSLLNo5QafL+Pk+phi+Nesbaiq8JLrAWblkhO1BCmS9XI6xY88vprK1hIGG+AJx0jrV
	 Z8DAOQcc4LrQliltzEDcAqD686CB8AHh4FPZ5JvdgL2J82RD13/Zz4tzNB5Wdp5uvmWrk
	 fSdPlrgGpKhcoc5BIgaAnTLsH68g9lwtBNTOQB2OYwDopEnT5/ejwzqlzjHI+wRyUw6ng
	 KxUPuzxUiefKaznNBp214enCRccuecWF1gxwIkd3VA0qROoS9bHDTZnpUfwXNTjVKmrPd
	 IlVvi+XE+4CbaQEBRu0EO99Tc3KwRCp12Wxt1ejxm5bXKhn3usdukeJdLQnERKnpWnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="gVbo/V21";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3036606A31F
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 03:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3036606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gVbo/V21
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2492762c88.1
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 19:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796529338; x=1797134138; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
        b=gVbo/V21g0S2wF+g1yC/bT3yhbr1GEzhKImdkmRassVC65JBXk60kPLgdBObDr94qB
         FQV8in2c/3xAJ2x72mfW6iN4EukXnEnNT1pZ4Kgzy2HedriGk+4wC4c2sF+fOZaDBxeD
         1UU1dn7Veo7iXUuwlxX9p30y9qAxKtGvQD0b0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796529338; x=1797134138;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JlGBC1oscyeyaKqEsRwmAT6adR5l6RmZG2lnSruGfHU=;
        b=yL+GJYxJ0BHSDjKMk3ZD/QPQsSJavzBIMu1RGHMmiLD1O5K1lmjhmdBSCa38QG3xTW
         yDF7T/yVRMokiW7kYbOz4EDvNzmCS3paHl8TJcPkxrV8QbLF3XKaAfYEy8z3ycTax1/l
         X3VAX7v+OHAeUOdfUSim/SBZPAvaS4yap4uq2ezoGREi/S5peVxa8pRQWuPuJ9trtsuI
         IVIL/gumPIr3yDssBw07MEx7GWjOXLSW7eYmPoOwsPaP03dYzJGFTSs8KDOCaeNYhtdg
         fI++osneosCJr7iee0el/28dTtgM+3yFnGSctJ79rfmCMKZjzspOGQENIRmnpchyNdxl
         fbaQ==
X-Forwarded-Encrypted: i=1; AL+hErFP4npuecdKMuNdg/BCX/Eh4Tv06mC3O9m9NkfNgWJqnqIhd5RrzJVf3v8vV6OGZK5gqOqaTlIFzOOCPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+8te0mUMC747fvNDiwMVXtdV274FMEx5J5+M8AKP+REYt+Q0Om
	tUKDLlBpLz0zZ11/brwRkNvfnHl7pNk7x1XqZEPbAeaGKE/5q05au8Nn1zy6KX9CdQ==
X-Gm-Gg: AZFdTZfjIeFE3ThuSgc6OnRXAFFXevz/Zbx89cPUQ5dJTMtK656nA07rlAG4gQj0wdf
	PFVw6bisTpn2X8MVibea5GrMUQgHD2sDsPuoAw9vFJLR+pC/RFjQKQmbbUv35FsDBnN+qehLgGm
	3wnpouAqN36AIbUgBvxM73W1cTMIxrx4X8e3BFid2qRp2b9dcKj0E/tZOoYrPgQwrLU3piQjYB/
	y9SXuOoT9a2xzhb92Atdi6MRJ1qWiz5slG+iUVLdfF/4B8U9QbrwyrC8PD1phSSignm4dEC5aM4
	qLqm/lfsXaKlgD8b0TQbZFFhcEB/SeLJa3HZdbKFVuz39LG0NlKNUY95D7qiIqjOOjPtnLZVLIc
	GUnf2l7dtD3CVea7G+NjtUox0qp7OeI4b1N3pwNSQ8N5kN6tzEzY7DR241+xMwcpvzuUPXRjeWm
	RjBMiGW+qYVBE7hR9IalVYSujCH9u4lVKbW/rIDy2DsPY6l35MmyV9A+JEwMDtmY14Fkj2wYbBr
	xW9kkaNQPZI8QPl32NlFPrcJcAAgizcJIgZATO+G7BD3yhd9GerUKhbeM0C/iaQirK/l5VQ9ctX
	6f3Av5+PoG2PnhmcCnAiIHDNMXwSOoE6GNMmAuufEzmJtiVkFWpomT+maaCuZkibtT8A
X-Received: by 2002:a05:701b:418e:10b0:1b5:b911:d048 with SMTP id a92af1059eb24-1b5d713a70fmr6819401c88.34.1796529338163;
        Sat, 05 Dec 2026 19:55:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm21870463c88.2.2026.12.05.19.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:55:37 -0800 (PST)
Date: Sun, 6 Dec 2026 12:55:33 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Barry Song <baohua@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTcYGKlBli05jpe@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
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
In-Reply-To: <20261204035642.582133-1-chenhongfeng0212@gmail.com>

On (26/12/04 11:56), Hongfeng Chen wrote:
[..]
> @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_add(amount, &stats->stat[item]);
> +	WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
>  	put_cpu_ptr(zram->pcpu_stats);
>  }
>  
> @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
>  {
>  	struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
>  
> -	local64_sub(amount, &stats->stat[item]);
> +	WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
>  	put_cpu_ptr(zram->pcpu_stats);

How about __local64_add() / __local64_sub()?

>  struct zram_pcpu_stats {
> -	local64_t stat[NR_ZRAM_PCPU_STATS];
> +	s64 stat[NR_ZRAM_PCPU_STATS];
>  };

Is {WRITE, READ}_ONCE of s64 is going to work on 32-bit arch?
