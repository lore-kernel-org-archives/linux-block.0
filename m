Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=xu8GRMPtwGLYUt8FagvQLIxBmEYE3wzKHBws1wDAGSgmJ/P7aTnfcM94X1zFB9/TUVdZ
	 stWN8BH/64nrPFdEDyyOE9AlLAWwAx/l6zA0HdfInvT0lzm2uABAcParnLIsSAJzsZ7YT
	 Nb6mLMmtg6/IOsRGC7DPGFg78oDGijgMDxT8gDZ+gXeDjm2Go1YDsXrYMIYqNatdDb2/g
	 LovjLadGWSbfxDom9Cz9JOPOA8K2WqWv2oHDmaxY46uXq0EorIqi7UZPJaGJRYSsIDMm6
	 DbyEQWWohq19jVL9W+fZ0iQYlCMux3fSt2263lAH4pvDkiIk8hEhbaKhlPH0Ea9XO6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=c6DOYD4TfFHE3IDwh8iQ6y2G5RPw/FZ4qHsQOjYQ1psrRdnjb8J0mGGVgFDPLA9bmkpb
	 eCp6GTi8G/PR5oQrc/55qs2/nm7b/GhduWvHaro1aQvnMyqUgKn9hBcpvQtALb0f8BX9f
	 64XRV+pJwjwZ6z5SbmzZyrjlYrcph8a7NYo80uw9re0EXI4N3ZGXzin6SkJl43No+BUCo
	 4BSG3kWODKqoIUY4xRtYMs0FlkqOPA0b4jV7VNS3eHCAfZlavbgzlfpdPJON0+J9Pv65u
	 A5/lvhvBCQg9DIuPmVWssK3UXgVkpQNOZDAPjvNYhn86xiw8pfwz8G2uQDYOcZFlI+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932D4606A31A
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c553eed3da8so171749166b.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=eCfezrAnwxnVPkd8AbZ9VPnSqWZNaMTbWAnBwl0dwwPzTl4ypggPli48mlDctKu6U4
         OxXuNUu/kH9zMjVQg/6Md1OmxrH0lrgzVmRFYKusJbh/ox0I/tA35xq3jE4wK7a2l688
         N/EE7lHAvWOCCmKxWxTyNz10SabLysRUwrHR7SLfNGdkmSaZhVD/ZuioNMlIhs6YeJGO
         x8Ie4uwes5Yz3E9i6wYZ4OiX5VLK3n9IAMCfnHkTxlG5/45Ean8u/BJM2SC+2+Kwytvb
         Mx1Z9jX2xcl/JNVT5amso1HXEO6DtGhhRuZXdpaNzaphBfJf4fwlB+mB41gr1aW8njSV
         pBrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=ItZKduFh5kFgXHDv5qy52r3DWFAzRPG8IYsIZp+GGAA=;
        b=g4qpgZUjp3CrbsQx1JFEOwSb1Z5PBNdnVZ8n3D8YcWrExkimSHS8FsZ8bOfFlO3hYu
         IB8GMjSbZxWenO20l9jdTwfW18BYb/2SJEBVEJJCcJ8mwJeCcXZTQEe0w8yGQCErVblP
         qIVMqNQXjfrQvVIC0BDDw8ZjMT5QwVHqruyS9Gv24UkFHOVY7AxMsAyEzd8LBHS8phz1
         zl7yqql/vVcIRS1VHS87qXkbdUdJ/f/d8J1cg7wOK9/AR0V/ifX6gs/IvxNfLA1sY/gS
         uonCJ5KBDMyvHWxNvrSw36xfbDxwCzbV1gm81k1ZddRmPT1MBBdpKsZgN4e6y5EQJ9CS
         wSmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=Ear1rJFULBLdVkMqc9NadyF48ioJOpQtoPuAh8gXSHko40QztiRNZ0APgcnQsHq9YV
         CObUjKXH7rdhOZ7U1wjAqyhBN71CwLEEFTwsvrX+jzx+I0nupAzFR0VhLgv3uEUPPF7g
         4PqoUimn4z67WJOW7et26t14qD5PZTQItTmUoGTq8PhsjAUl0BNOrRooCyUcG+/MuFTF
         tjWfEupzJ+d8djdYAe2nzqfAkNsw/8DjGR314ph6v9imZ5cVRFhBHhd4xE5eKvjVBFKZ
         Vk28A+QC306blygxHkFiwPEK6o4g7Q1HkGMEUabdKZA+oWpQhcdY378T24E8oLY5Osen
         90Ww==
X-Forwarded-Encrypted: i=1; AL+hErGWBWroYval1P7sOkgvGBuffjvaOX6GMPIgC776z4NwR1MvVUCeZKJc5BhfqWCzNcBpyYizkkqcImmeOA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tpSxM0+o3yglfkfmhgT0Ndl1Plat1wYqkzNbi4YWaySfSeOO0
	HNy2/H/A/PgrvR0UIBHsah043xD4cEJBmbDWeUgDfrUJ6Yq552M3LfcMq8Ei3XNJherGnOnipAE
	vE0oJttPcr850zwqLult/eH92qi0z6UxswEhHLhiR
X-Gm-Gg: AZFdTZeDgfjCTfat/yosR6npGT+HIka8U9AcPOlCwc1g5YuN36BKWKUOOITBExC9iCQ
	u6Jl+i5G4xFU6YOfUDnkCG4xnhy7pTJ6ihTwGiPXcT4Xocjy+u6vY3QjDV58k7n6n4/JEqicAHm
	J+MNGYZrppKtLpEcBFsTsWXWaETi7kQCh6k0qVXepKiHXUnPms9DAdlD0lXRL1NhwzEsE3a3UnY
	/mj5Y3w1of671Yra219XyrBIllfRo5Xfh4Sa5ZBY7veOaDnsb7F+Ix1bqLv6CT5Fzx1Mz1EC9X8
	MJlMu7NJ7Y+rtcoxiBgCFhLh85BrfbJgHNErhY5N7/B8gMmgTlKdcmeN6vx9LykQ8PmZGL1CPXJ
	qXhOHlYf1EsxxXYSm+9udk/W19PIYJoKW3LERDFH/ezmLttDJIZQ03vUm4Qh66ZCBluvd1i0LqP
	Oy+ejpR8Duw8SSylGoCSIGdD0GudqFqEVacLHLQXsq+9oUVCagTBLBhfPhCzOym0LlUcjdQ9pJp
	cE4oGppf55qDRDCl4/pOLOE8gFYPfOSgQKnbdglJ3wH50isV+wQ
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
