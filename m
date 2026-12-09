Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=iJ6ethCotGD7YJ91Ng1obI6xUY2B0ESySk2Rwpb29/u90otnboJpNrVgWkfRbo13jmOF
	 UE10TU5o5o4COqLfqUaDo6AB0jnidcJ1bxx/KfVe6vUQ6dJKjaSdCeibyDjicmtLiEPfj
	 w7Hm+TOIlUBZTW1m1BJZEWWbV1PURibwDULRkZzFmcTrfweFW8IdCmZgN2igUiaJJIsX6
	 n3ZZjHAusPIPjanhjYnU5yW64w+6PDTDvEoPQVcEXjHgwbctxCMk4k3V/hFQLiak1xKjk
	 OmB1Ksn+7bgX8kMpH3WFCR+PFbphWIIdY03eSYWqEtfGh/fO2Uyggqk55QVqEEFNzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=5r0Cs/PNRSkwGiiiVxqovQlis6nueuGkEVt+HXK9KLnKWxFs+ETtSUVbfV15udccPX8a
	 /LbpyMbSVncInELvbPtFxybHrYxv5IDjwV9/w6FOYXwyALzcLXik86VNCbw8MNw0bKJy1
	 WeTIvlioKdVHw2DkRNzJx/wheTc0IQ+uOsTqQWHoVCGMaIEXI6gUJ4rWjYcv/x/6kClHr
	 cK9EO3f4fui8HFcIyaDghx7alv4vhdXESJaBBJS6q/5K4JOlZB4XuidZtk07cvGiP0uT3
	 oX2yIDuCc7JCeWSnzHw1EMIT5PFKgzrWH+CaEhBDqkSo5kZvqHyDhJkiqbFDxaE2Yfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0024D606A68A
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0024D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-99e145569c6so270768241.2
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=avEfsFrjuyBH154y5RWSgPh9GH02SrPnQHeXFS8aqmkBn9J78QnMSV15aNMEslmRJz
         z4neeFdmtPvYfgIpCDwLeCahBMr0rsnt0NxjCXgjM9fAaW4ur50IrPNpdtqwDDPyaAZA
         kBPvtY7t0aUZQpd1LFjHigZw5OCcOZBZTykHvHWgVsVe3NZ6FspPTmHSg0yBBH3EFfBL
         t/iOwouK+Zb1QOX2aCAX6Ck22e+lxwaE8vBtccpw5wTSpc4OLwl7YBCixXHBM3LujCjk
         9s5nVogRzr6FGBTVHeIPFz1eZykdekyNcG8tvNkoSNmyiiDMQixM/4GLd1HU5lgaoCUi
         W55A==
X-Forwarded-Encrypted: i=1; AL+hErGCln/Rrg1hA98JyiDUv+61R1pYzo0qpgGH2ufEne3NBwfgr+ipAYJ72bMbYu9ApD/S042gW1Wg/JCx9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCv0ksZRlOFdgsfkqhtH3yC4qF7lIsunNEHwt0ElKd3u93xyvx
	sGqxiPK4AnYmZq2/QmYP8WNDVV5S/hUIFsiDjVqNRI6pa7tdELLoO5cP
X-Gm-Gg: AZFdTZepBUtGckUDbRhrOx9kK9VteRFghlSeslDhfSiqQmvOaHb2KSd0Kplb8U9r/2z
	wMUHVbiR21f8Yyo0iSM5N4bJPUOPxDxeKUa3peqszBH1DRZDJ6iYYJTJjIf0psChK2RA8VW4Wh6
	UMY4DkkY9mf7N41K+h8HZdpnZYatYV84me78MUo3iEn/HtaXmov3OwbQiX4E8TUyyoKNWGwzgtX
	cCdNbwzydxkqB1453jIxDPf+a6Ct6Rw2Q5TUoJnk/q3kkCOAA2BS+mSUO1DzP0/G5+8ZV7JKs1S
	XcoQ68D+2NTvx5/KpT5pWbzxOjNYifxQzZdxCN6T98VxV8RE3laARq4mSERf37WaQRvmZ6Ait11
	WP1VnbXR9NjqkSJVhd+LOA2ZLt9t0eGNcVrjH0DGoJnFMZiy/pisk2fjQB/oC71n/3CKqqi9sIl
	iZhUSZ2LoW8ljUtxJ8Psst7MTymccJWIOfWUuA2iwI4V/s0QA8+L2kir5g6NXWD2EgIuwNuMhDh
	fS7P6L+oA6mXDwQTQbReIxwEqNEWVymf2VK0YXB2el2oZgbxb7Fn8gbYD1kMlhw2/jtUYpDIqbA
	JR840OdzMMNlCHS9PcIGTAjQ17j9FbKKhD853WHV/UawLIelsRAmZ3sCnQlIU/Ml1puqJbihjNQ
	bYvG/lAIQthFLPPqZ46UKTyinpoU+ozVSyg==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
