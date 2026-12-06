Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541382;
	b=p432lmG/OZuDehtVoA5n+UqAF4usm/I5AEz12wAn4AHOHetZqTzVu4Xtb5jxe6HxsHJO
	 p5MTTWIegFH5zffaMlRzWQHadMJoUkxvvCH2ovNgOTvyvrxaRfJtZZ+ZO48Pfx1taI+nV
	 oxo/+liNXgTp9FpdttnCO+Pw8L3ZHicJmEek4fqXG0C0VXsouBhOvkSa9FjXBYjE/EgRi
	 SXa7XZuNC1CwMVDJxmQWRQwh1DBTEAcbi7Zv0CdicNlC5x362NkcT6BrB3Q/fA1XYVXE2
	 K9MF4RBOybcvFt+hH0nY4vwaTdLijWXKn0MGCw+UES4rfpPoEGzR0PEhM1jg0a8Ox3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
	b=dEr1x1fTa8alqKX3aj289qMBYHyEBl6nSgBn0tsLxOetGPxUxVrxxeaAsXNBaYD7gzbc
	 vuysiCNr2N5aFvvO5vegP4SDEORDPjkxysTCpHaXPO6Y+uhddAwq+s1gl5z3sbNJE0Ynf
	 KOBgNzKV8rGbQSk/5wChokqEnW1g5S4cQ1lVu9UhDgm4FTTnHQyL0RlZxEKMUF36RG3Eu
	 hXl+C5J1tgQ+3adk9YWJ+v7AquVyKLgXpoduS+dsfcN18pqX8zjcRKDW/k9ZK2kUAN+Ra
	 FH4SdQRzEGzkDP0q+8alP/ff7tZ5A8AnjV9MbXOQHRxLJgvlZukKBp2gboWjzVp1urA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=D7Vrsojr;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C639606A321
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 07:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C639606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=D7Vrsojr
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2651387c88.0
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 23:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796541381; x=1797146181; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
        b=D7Vrsojrrz/itpL83O47LNm3d/5BgPxTntHobm/4516K78OAAvAJFEZBturU0T1+j/
         RV67M9QX3v/hb2+QXpUPa2ybB1tXlbsbg1TdeR5yLwO6hzfDVVR7RGiAt9g9dBuMpjQR
         nvC5mZIp3E475+PsokhBtQjf5YSY9vCY5YPr8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541381; x=1797146181;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jy+d9FZRTnP66DSQpvAjTNyGnbWkyPagcLfT6ZCItI=;
        b=DvojGab454ti6xMw0szyKbEyI5bmkc+a0d5s+iO13SIqc6FFye8oTkhqxGQbo/PENz
         Tw4n1HsNqrm3rA6RZQXAejr4yhyYDjmNP/eP8/3SkxxMof0B68Nk6jeyHYYN4m4v1t7N
         8YBpuJnmHd6pO/3xNG3SMfCn6SV7wrj0TZWDbHKvLSMXF8WOlQvy/PfNq1Q3P2fSStLc
         xIo+qovgG/fy5DwtkblsRO2dloxJ2tcLmw3JrB9OtglvU6HV60RutyOc0XcxxZZKQ7VB
         O5iUE9Cn5Vn0c7tbAyRQBANPM68Wqo5UH6QsUjFL7ZaNNFRfqEXexokEnWlhMN0slS3t
         8gTQ==
X-Forwarded-Encrypted: i=1; AL+hErGhHIyiz46PH5Wd0oFKLO+HiKYHOoVP/NUr6d0Sw4qqPh6TEu8J11MfOMovTEmrdtFuqEtQvA3BY6uKDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8VyfsxIqtho0dzd5q3xRZoPCwLhl9QqNBpyzOhTD90MGpu6LHI
	IsRas+V0qWX10N9opMdwPrQBpIKFCttZqi9pZvHEOns92R36z9o6ff5FNyXEvqGheOJyohuP9Ks
	IzoA=
X-Gm-Gg: AZFdTZdIOO1/2xwbu1QUduOe5FypwtLY3oSP4d/OBgWKR3++N1N1XOLdME8QmofTXAh
	NdDGee/03gvOHlO5cM9GTvPFPyJ3bbhlHSGbLryQm4LH5u08BQwS+f26eKvxaOdqo+DyY3/vb9p
	Ym99fr9WNV7UA6hJOCoi5ovhOu8ACMSSJ8KEpLnXYTNX8I4GbKrR3WIj0VCElId+cCamFgbW2aB
	mb/sj3EKqj4x5Jg22x9BELY/Anz1iE/Olmrxugw08ZAHR1l2DuDrCECgWXeDN76Yoxg51wp1ocM
	hjoRMgcMJUNJsbzYCqCsoKCVRZEkAKXEA7YEs6ltlfWYMFH/if84lqrBKb+hsaAYc3QWIdLkPvz
	3epz/dxonUCDz6zu2Td9LNbScWw9wFDVlRufBoYU7m2U/TbdgPHBELy/GOp4PTdUgcZmRWO03Ec
	PER0XZ+PTqI7LT+FzPgTHBrvoE9Y2n1EnPiCqy3Xej2/nPPSKZshKVjiY9YkRMi/fqPrIDC9kEK
	6qW9KFYNHnaBF6wlFa+GkM/hLYZSSyIHdIoaGvGJIhL3raSmdlMvedcflcHZOtO2CIPQLXs1Bm1
	v4ihtyG5hPyZm1fwYFlbS/pv4x7Eb8DvpwMzkfLjLvPMMj1Uy4ruMRdB50Ry9YU4nvWq
X-Received: by 2002:a05:701b:2052:10b0:1b5:cae0:473c with SMTP id a92af1059eb24-1b5d712839fmr6453769c88.33.1796541380953;
        Sat, 05 Dec 2026 23:16:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm23610082c88.1.2026.12.05.23.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:16:20 -0800 (PST)
Date: Sun, 6 Dec 2026 16:16:17 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axUK_5bEhkfaJo5d@google.com>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
 <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4yBPX1f5rvrcN+OMdW_S+tcWB8A+6533pnn8PYq0HqaJg@mail.gmail.com>

On (26/12/06 14:53), Barry Song wrote:
> >         ret = sysfs_emit(buf,
> >                         "%8llu %8llu %8llu %8lu %8ld %8llu %8lu %8llu %8llu\n",
> >                         orig_size << PAGE_SHIFT,
> > -                       (u64)atomic64_read(&zram->stats.compr_data_size),
> > +                       zram_stat_read(zram, ZRAM_STAT_COMPR_DATA_SIZE),
> >                         mem_used << PAGE_SHIFT,
> >                         zram->limit_pages << PAGE_SHIFT,
> >                         max_used << PAGE_SHIFT,
> > -                       (u64)atomic64_read(&zram->stats.same_pages),
> > +                       zram_stat_read(zram, ZRAM_STAT_SAME_PAGES),
> >                         atomic_long_read(&pool_stats.pages_compacted),
> > -                       (u64)atomic64_read(&zram->stats.huge_pages),
> > -                       (u64)atomic64_read(&zram->stats.huge_pages_since));
> > +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES),
> > +                       zram_stat_read(zram, ZRAM_STAT_HUGE_PAGES_SINCE));
> >
> 
> I'm wondering if batching multiple counter updates and reads would
> help further, along the lines of what Hongfeng originally proposed
> (with the code adapted to Sergey's new implementation, of course):
> 
> +     stats = get_cpu_ptr(zram->pcpu_stats);
> +     u64_stats_update_begin(&stats->syncp);
> +     WRITE_ONCE(stats->pages_stored, stats->pages_stored + pages);
> +     WRITE_ONCE(stats->compr_data_size, stats->compr_data_size + bytes);
> +     WRITE_ONCE(stats->same_pages, stats->same_pages + same);
> +     WRITE_ONCE(stats->huge_pages, stats->huge_pages + huge);
> +     u64_stats_update_end(&stats->syncp);
> +     put_cpu_ptr(zram->pcpu_stats);

I suppose on 64-bit this just saves preempt_disable/enable, as
__u64_stats_update_begin/end should be no-ops?
