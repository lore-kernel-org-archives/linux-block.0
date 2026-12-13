Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797154295;
	b=pCKUpYQeu52yoQ21GCvH/xaSmTCNzhCxwQE96GL5i2yt6JXn50qkkKeCs0Esswusv6VL
	 9PmlCDkNtktUSjUUVpH0KyVioVtFWUe+xMRlDAYpM0h6hbKQWs3rUo3zeNnFD9ptthqmn
	 G9EimCh+EQHm2eiTRNj4YC5rWmvupqq4lkv1lvMDCs4Kul0QQKRzNGATZigV9tjm5j4Ny
	 nB/POrtMnfJbI8q9Tb59JoJXC2f5nxwcmZV7SYl1LrK2p+fch3xGpmBM4HK503WjKaztU
	 T9NJ8i0v1mtUm5FFq+1IYIsHgIb1MMGPaClQJrq3j418TWdsnoKlQfwSckjATd/HXhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
	b=u7nMSlyS3EruEILJqy54nitdshgpWu7vALMSYbgrNAZpo+SUfMHSyad6IxDfyiSxliWm
	 hW/a8YVEyEUWSBqjMvCvLkPPHRyOKfO2RibH/jKf5pD9Ocw5HDSbb48AuBuOT1FeEBysK
	 AHMthSbQz+IE6Y5v1zGMCZOC9k3WanWLKC/5SKr3ztbBnZusfpG3XN4u01jcDQAQ+L7RX
	 qxjwLyCkzsCJmrOOkWBXWL9H1x+1jIyBZUwBqmOnuHL6Yu5J1Z95dUkUIgOeYdiR9nW2G
	 9x9CDt5AmywyiCh9yFogjLmfT2Ki7dm23hUHBhQ7cBR62y8tAc6P1SsOEkNzAHG1Rpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="StKQ6/QI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 129A2606A31D
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 09:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 129A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StKQ6/QI
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921e822b7f1so29431916d6.3
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 01:31:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797154294; cv=none;
        d=google.com; s=arc-20260327;
        b=eo1Gv9pLQpuIMWWeQ/ev8/nIHLQR/30ABurre6ffZcu/PWR1JP9Jlf8/Hhm3h6gZUq
         lLKJLN3KkqKfFfL88fDj89L7pTOw2O6er3Gcv+8XFPryfApXCrBT1gycAme8AISb5ykL
         d7AgnWEeXZXeID6xDgYzcAM+K+2eT7upMokMmKVTI0WuXfpwpfGsxo0x1JLAt7enlQpO
         4ihk7k9GKY2Awn+ASChsMXgxZu1KiV+geGcnpMgq66Tkh3kVYN57Qm8beqQqmlH0Fy8G
         X94fq4y16bM8NSJYrZY7th4m3h3acw9tDSYEhHgucN0ekyLjPBQnZQGK3f+LtSOpTFTP
         09Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        fh=ppRfaUsa7WL9jxbrHEPwSDP+WEKTCJqCyd639bgvirc=;
        b=GVt4wGKt6IBzwfzsD1xGqxvDVhzJ0cr89m7YR1WusjQyfledg0yAX+mk59By4/e7m5
         fXt4mQerDI+S8+gZE4N2ZyZvt8KCQIREiMn1mYkGt69JaUtRrHZppmOTu4oIU8csTx+f
         qggvJy6EzlYAc7MJ/Kv6l9y/W4ad9xgjQSULwcrUip+uVl5n+v/eK2p1hJfaSreLtqwb
         Z51JUdbC4Pfha6swxDLfFMh8/O8mPbiNpLklii8qrlmlhu/2UC9bUDJqDHu28+inV+Gt
         LYtWbJx324npsHPhTFzxHC24O2KmKL0YXv+aOWqK/Vxa4fJ+pQN6m7w7mKVcWJNsqT0d
         Btdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154294; x=1797759094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        b=StKQ6/QIFykmm/5JXC5xbvxFwcOnEdo//E7KrB6VzH05A7f1rf4X3edg9pyLpFw1Tk
         3DbnfnpudVXlGjlVJucBAE7uCFLoDFezYoll0I5LTe42xKRpf80/Wgxa/zMJrI80bDZe
         NmHQEDZfeyr8wLr9WY7NmZwMHotamRI5bkcL+dcWyQh65bpnhBLthzCO2S+eAjLQ9Pv1
         /uIylgUG9XM3Rz7U7DRuXecGQuiyFRpNkPBvMNySZdXqdh+aT/9ppWwgpCdAIMVsLIqH
         jaG53fCL2VfSx8xf8bK0sXHNANHtf7lz4funERa+9Uk/ByPnS6dfLdr4tOiYjRCelQYd
         monw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154294; x=1797759094;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eKMI5QetGpY6XPNmijNRGSf4bbGNT1CRXo2Sl7scVZ0=;
        b=H9RYrgS3wFurof0gqkO280QDQSeeWC+Dt8ZjgGbSI3b7GkZePfGWNYlTc510CLR67y
         +ZumafsA6nxFEthM/bBjle4A0Lp0F+QqRk97FCr67ByUBsSoPQmL+HF/wHDpsdwb2G4K
         N8SIXjLsJbH3sBkOZ3DAzsd1M2wHmnc8vQJXPtZnySkzY1r9TVZxjd6YVvTAJpk3oBCW
         0Iy39YuuWKOTNDzmmuiWUx4CpHbq9dX/GXp5JsSb71AsSafDuSxn2eu2pQMJ/haZ3HyR
         7PU04mJbnQ5s6DPjw3e8egmpnoSpGPYUJw5Rb/6XqRAf17V5DaSOHgWrTcf5f0NtWaVv
         KG2Q==
X-Forwarded-Encrypted: i=1; AL+hErHqKcq+Ich5VIEe9hQ/JDgm6tAu/tvFfd2HMbY901hUN33rYSRicQ7UmIxMs5iMoeEdE1Q/Nl862E/JbQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z91kZnS8iadj6w7HUzg3jaorJlOuWf88PkhHaKmXQJwD00BF4Z9
	G3Ge5PC16YxxQOKee0PiimSV8dWoCiRYT3vDv9G3aMM4IAMGFBfErJJBiACXuFrFksA1aBB7RUX
	jTjlnHuhdB8JWsYZb7cO/3QAZb7iM9lc=
X-Gm-Gg: AZFdTZccns2zrg/ouy0M5YN3OOxJp76AB1yV5+7nII7mugORaWXEzMCoOe99NxzNP+G
	XHE+9U6vqpLFExdkEtng20BsvdmzAzno3/OkA8TqTHWlaKwuuVjA/MsoKiMgqKZjlNjyPrsr2kt
	l6KFb/wTem2CddaFhMnehtMksSJ+pml3dls8L0aJO2aJGb0qLPn1RsdjtfZ2bRvaYHKYQcXVfcK
	EAFlDeFWQSQHNLcfqVMy7vGH306N/SqTsrPyvadrPuQ7y4DAFJuzhWP5hWjgaLbKrPOaZwbDDGk
	E/s9mio1PVC3g1AhWKewhd3VKVJ8ibW2KCEyE5Uqg6uc+8wcPyuqNhixltTbGrTrOZiIpUlvNfH
	Gvdoyv1vu+89zLDdASk6VtsISmQ5ZtgNGyAugNjEn9XVlrCrzbTZQddQl5kZLwIVy8iEaKxFV6C
	RsQ4QckdreNXHLwNC00dU/6Mo0ikXW8+EFobA5+Z6R8twpGTYEy38nXMzdANp7iTvQEtrZ/vOXC
	29Q3EDdugyL5139saHmTwQYHjKCqfHzQPTN
X-Received: by 2002:a05:620a:288e:b0:949:8119:6702 with SMTP id
 af79cd13be357-94afdcfd58bmr668722885a.10.1797154294022; Sun, 13 Dec 2026
 01:31:34 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
In-Reply-To: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
From: Barry Song <21cnbao@gmail.com>
Date: Sun, 13 Dec 2026 17:31:23 +0800
X-Gm-Features: Aa3M54qy6jKXMKoxodK5LZqqKEc9p9s0CNhEKcZrd6thc51s0YBnNUhTGAku9vw
Message-ID: <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
Subject: Re: [RFC] seqlz: a compressor for zram, between lz4 and zstd
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Oct 9, 2026 at 10:33=E2=80=AFPM Martin Leitner-Ankerl
<martin.ankerl@gmail.com> wrote:
>
> Hi Sergey, Minchan,
>
> I wrote a compressor only for zram's pages, as a personal project of
> mine. Before I send patches I'd like to know if you would consider a new
> algorithm for zram at all. Much of the code was written with an AI
> coding assistant, with me deciding the design and checking the results.
>
> seqlz stores pages almost as small as zstd and swaps them in close to
> lz4. On a Xiaomi Mi 9T with its own Linux 4.14, seqlz as a module,
> 20 000 pages from the phone's zram, the whole page fault per page:
>
>           bytes/page   swap-in warm, A76 / A55   swap-out, A76 / A55
>   lz4        1300          5.3 / 16.2 us        10.3 /  31.2 us
>   lzo        1216          6.4 / 17.4           11.2 /  33.9
>   zstd 3      898         16.9 / 47.5           34.7 / 133
>   seqlz       935          6.0 / 17.9           12.4 /  38.8
>
> So 28% fewer bytes than lz4 and 4% more than zstd. Swap-in is 11% to
> 13% slower than lz4 warm and 17% to 25% cold, swap-out 20% to 24%
> slower. With 25 apps launched in turn, 1.5 GiB locked away and the same
> disksize for all, seqlz had 3 cold launches in 3 runs, lz4 24 and zstd
> 6. With the disksize scaled so that each algorithm gets the same RAM,
> lz4 had 54 cold launches in 3 runs and seqlz none.
>

Hi Martin,

Nice results! Has this algorithm been evaluated or deployed in any
commercial products yet?

I'm also curious about how extensively the correctness and robustness
of the algorithm have been tested. Have you done any fuzz testing
or long-term stress testing with data integrity checks?

Thanks,
Barry
