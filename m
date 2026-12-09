Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781788;
	b=0XGwqqtbc5D/uc2yIkJat0NY+MP0ZaPIEFS4Un/4qf7tT6xHxDVfgxeMLcoXnbXcHskP
	 fzlBYYG8boCuRFKeTAq6Ld04+Knbyvq1t0hudtzXvbYW9edMdW33YPjBFU/A9Qsj8orLq
	 n8eGsI60KG+w+1zsKJYAyOncktkE9EDc16Kd247Sf+e3droQGXWHCz6budNMb/EO+le8r
	 zo0CvzjNipxliTwytG7OsiG06TRXEf2zy3CSC0TYNpNQSs0ZXFR0BY5EexUiuLrMD+n0q
	 wpYCo67fWDlbUx9VEQrCSOwyZ1RGmNsf0uS5NtUGGpeyJyjD+YRXSv7WOnCpJ8EmJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
	b=PXFishHKu962uXrxoMdQQA20puk/3p0Zd9nKMEdY56p87IYtH+GbB87Zv6To68BhqccT
	 JGHJmJIt3lqrCdjblAPDeVcLHvD+63NBkftGGr0tbQyouv1VserUEVP6HTizAnRETBC3N
	 /FX2qG7OJJbaSl0BJ+KZixszrRjFopisLahEue7rOZA5yLdcYAJVLJEykZrFWjBSoiZCm
	 OonGvJHvI4s+9FPuPsj4tTuqQm1x72dCZcU7bP38RTQz5m6hPZQQ9S0SZlC/gN4M/BSv1
	 483E4mZWtiMB61qpWMCVs7sg+5LHki9m/Oa8gPc+h3H5RPpGqoVLmwuXNN4diqo1KGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QjUojPNy;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD66606A320
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 02:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QjUojPNy
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0426a65e0so2681635ad.3
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 18:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796781787; x=1797386587; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
        b=QjUojPNyuTUaql88ZdUL5ruJ9md2Wv3NCHSz8Fz7htLm0oQLaBz622mOtIZ4DmdQe3
         oxnAfiTGTcig5vLXjcMsr7A0umXgYEIwEoTSdLHvw5J9Qvn1y9SqjzUlBj2RGxhe+ohf
         sHnGGePSZ/dug0CKd+ciGp7a//mf/3IDd82q8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781787; x=1797386587;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
        b=fFRl2PY+K3SAjhnXzAoHMdFGs1/EXPOfmyd2MULq7pDWnByGx2NNPYxlb0+DPq6t4d
         qgny/U0yoYK0VQPRJdl2UkJfg21VYYNivw2nH5wOeD1b+TGVzRF4wnPXP8wVtm2pZKCi
         8diEBPbynYmFU4DyOy5tbViEDVFruZIKyVNNkOik8vsVSuKoErTtW6owoTxtuX+TRvkE
         ObB0RwMmP9vAwtATfuup67o792wVETstBw7lRUAuiKIeAL6g9kwViTNfV09rLmAqHCo8
         gI2FQqYmTDYkcrJ6WOQWaJIP7MBIlikodEDHXfvaIffuGLl4lQpfieH1xACLLD4TIuav
         Wn+Q==
X-Forwarded-Encrypted: i=1; AL+hErGNkRcy+ZY4KJOhy6G7e9btwgqXpIUzH2PDRzHXYY3u5zw66DJh0sKNJwUd4W+PXgM+XtDlDrjGPhhwOA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG30DWOEi5fCPtU4vh4JvuDdf7xJoaTSGy9MisLHXvyHtGXACpX
	T6ws6BgQodRFw2v3M2Tm9xjb1tyI5+WcnhrTZ+HWujloX34dRRa5smqjq/OwwK3Mcw==
X-Gm-Gg: AZFdTZeryzc3IC6009ruWxDzJNwcycr0LiNXRoRHZsQBgjVi523BgIwU82cgv4+ocyl
	p+k9HpI00hXgFOkfeJkfPTV1D82jBVXt9jB7t4sIWBmwDafFuptKsdg0TGhm33G18oc20WiNFrX
	955mlOEwWu4t02jZGHKcR8W/eHHEY1IjG5wdn9xOCNwbeegHcE7avXDTf5EHrgmo2QNe0kYhWb7
	fMJYpUXRu2uiHHcU8AkuzBh/1eNGDEXH9jWVBsgzxLGQhieSGmuR9SaQqBBr0/z9fFqIYvj90hz
	EtPamIFqV+HWg37xnIm7BI5EgYpVIv7neFaoR67lEPvU++hQqjERzqWz5Cw//z1qmnJNGXxMOi6
	0KNM/YWukKXTspq+YF27JnoMeJ1oKyQOI/puIF1usX937+UIMxnPpzib9zYCwMNwx+1a0SeLuSj
	DssB3NrdyRa3dlsL3dgBBpWj+kHnpFSSZhVhDwGAWYOSAosXcOhZFa9josFctqyE3VEJFpPTacD
	ZUjAZBFUmmE/+N0bI/uQt5zFrwNvxmuIjfGT/CbTwphPMRO2k+iJACzuTYX2uKH7TdDlTw1zdDw
	2GVMsOONwZuiIoMzfJluV4SlVLQ5RPXRAC7E0pi4PQJMv7XNtVc7mtKawqmjKskfmiOl0jDIu10
	wJ43rh3MsQZ9Y
X-Received: by 2002:a17:902:e54e:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f42c34b574mr13239755ad.9.1796781787105;
        Tue, 08 Dec 2026 18:03:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde73sm5172455ad.46.2026.12.08.18.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:03:06 -0800 (PST)
Date: Wed, 9 Dec 2026 11:03:00 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axi2jKUf0NQkPjeR@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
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
In-Reply-To: <axiIkDkzZaxRyK8-@google.com>

On (26/12/08 22:47), Yosry Ahmed wrote:
> On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > Pixel 6 fragmentation numbers [2].
> > 
> > Removing the shrinker avoids mid-swap compaction stalls, but without
> > any automatic compaction we risk regressing memory footprint on systems
> > that do not run a userspace compaction daemon, and on systems that do
> > proactive swap-out without hitting memory pressure (no shrinker
> > triggers).
> > 
> > Replace shrinker callbacks (now removed) with deferred threshold-based
> > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > configure or disable it).
> 
> It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
> tunable there instead of doing it in zram/zswap.

Yeah I also agree that zswap should have sysfs knobs, just like
zram does :)

> Should this be the first one? :)

Let's think about it :)
