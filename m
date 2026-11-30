Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796032438;
	b=f09GDRTf1r+lqffaxOwDEj5/DemjyRTjFwLUr+oKECcegXchhmVF9oT+IySU/ATKk9Le
	 ipO1vIkAkwuEtmBUpYTDsLZFFyOeBtvdCTnJ6cu6pZu+rlhbpUJ0hxGSLirbxvc/3qEIZ
	 aab5socjLdi2Rkjur/TKmJnW68zXzDx2OABfwwtrzi0dBs//mv6XwBQdYZ8OADhq/M6CX
	 Sx7SkfgT7yBjSU6ONxU3x2O3EfIlgWm3ZEHiXnWcytcW/N+drCRTjso9Dmzdo+kLDTejc
	 RqKgmHYzl2t2Fjm9t0rcbE6NJORNczxCrM1hA14ewCj4PUXEZ093pLJ257NRnKYJZrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
	b=ANBouqfLxSmy9AFDULACzTw8yVNrzcKh+Ee0/kiTzHb9yA8e8exMI/zw3SQ/xW02kX4b
	 Ugiy3GReJ6DA8DpTUK2LJn+aigmipXECPQsQ+4hZGuRruwFB+PhygOvfnixb1T/Hy/on7
	 mvBPUuXRe6NdMFCzoA5qNbriccKvTzpqJlJEX2Ng1N9LTNF2SliCbAwh/SnRfdMx5qqDA
	 YaVF99PeohEFCJeGy5Z19/rQpVMDxegVjVyfVvI5mMpzTY8uVBxtdBTCYjOZ1VhB0Aoj2
	 jasAI7a8c7I3DRW+hJw3nqM1JHxxR2G7ID4kvee6HR/fVvmQawpy0HKHrpsaAVNVnKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eXfzZYXI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF08606A329
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 09:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF08606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=eXfzZYXI
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c51a02ad3acso867511466b.1
        for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 01:53:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796032436; cv=none;
        d=google.com; s=arc-20260327;
        b=r83WHSUGiR8M7/PbwvtyzuNlRetTp3F7YiHhSIbPsFiwXwh3HVE/sFOCGoZBKgOZHS
         R/foLjrwiqWgdcTzQHW47eS4s+RP8gYq6I22y9y0l6SIA88aX5/MmthM1pnoZXqHjgro
         SpPjYLBzm8RtxNjSn2su6UJDpAsDXEsk9dcJkBvRwQhNCBDT8/9ZXtYKNyHIcSLUiPJh
         b3E+sI6FX+d+ai4BKiZ0o/cKyRFTuLXfa9bC1wg5wU5P34bkGJ9CY9uUN39uGnlFHEdk
         Bw2fTqOe8H0jz1HoC51Wg+L4bXRWGIQWMpW07ueY5+V4dQ4jiTC87Aat6zQaHreRp9y7
         zgPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        fh=qvtcAxpl/iST+YyrFthbuLRPcMH+s65Fvd8lI0987qg=;
        b=Yzr/RjGIaOF2sqjWk2w7/aNOEQtE7lpBwgFXGPrPxcW+phDnWInyGL9/nE18TrW1tq
         aKYdR7PKEgx2LAYETw7xGLBzuM+ygPy1RxSuiqQkudXXWGoYguQ7MB7+sHYfndmKxoWz
         REq3mRiqTcf3eIWE4CIHa/PKCzMX4U8na20oug9z+V9LK9ouR46GzTGQLUZ6Qf/ZqD0T
         xtQJ7/WL4fjteuy9DG7eha0s3Ih5clq9EvaAuyorIwk22Qd8gDY7FRV5Scx7PN8ab6dJ
         ZK6tnzfB69gHu0rper4uQAd79W72oPl3hBSZ81BZOUAXRzc73EjyBnYbh1QlmtQ/0lXf
         0LBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796032436; x=1796637236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=eXfzZYXIN0soBCIbeeIek0zr2f6fDjg2lhHGrEVxp/m/qqtxOCNf2XDAWeQkh5UIJy
         GLlkDCBHCTQrn4522TouXBxjrGEp+iSKC2mjY6IY7zeJIE1H27V/Jp33L6nb/wFH6OZv
         DknBL01daE8JHEP4Wu0W924VKlttjFWX0LzfX3eOq6Xx9mOxmbPSsAQivL5TKFGPF4ud
         KpNj83yYxH+qNGcLxH7Pzf+YMl0R/f6hE9o1r5XVqrW3MUDTWMMd8sxdE7XS73wn8Do9
         cHVD3Lwr64aqvG+oLYBk6rfMKp5uqFZo9686dnSqaISlX+LiGLYRQgDZKNOMD+S2NsfV
         CVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032436; x=1796637236;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhy2s1hZB4khpbjk5+3JycXup7bjh6TitnsdfBaGKJE=;
        b=1+BMl2rhSZZoNIMNQuyUUXry9rN+EKrwo7QWEYy4mpLAlujC8CAuEfk/tAQR+pZ38z
         IiBGwD+l1f5ee0zbR4QZ8aWWTcGEI7bQrn0sOCsGd6xJQPZXRV5QZ5aUx8tJ9QNJIBbs
         76NBo/80tpCqIl5gXff2mEBFVOHaGlAPiARG1k7cclyt+WXFT/1rchpNKZZtpf2UgxnP
         Z61ciGEqNDmGnQ0n29uD5rmqZpIuG9SkeF6Sz10t3tD5ah1EjG0iQ2bp111VE2I343RW
         dwcnaZxENlArwBqA5KcQi7t7nLIca5hDnvxCu52RLTDy4y3gsvEHqgThtfS9d/PTJcYx
         Sr6w==
X-Forwarded-Encrypted: i=1; AL+hErHleUxzKOrVJHyKe38AjmU/hYef16LEZwLBKYARIUlRSJimkWWxAEZo4+BN6RfNIsOgaWqofx0Sys50dw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9j+eGCqj+qaOGTBKI64YhoJhdLloRYN530omik4yMWPaQCPeTN
	BJK7HFUN5Zi4VHIf/+AeE7Lwc/qtq5ChBShW3+58PVeeR6GBRbQpp90vyRm3eoa09nila7CGL18
	e70c5ssWvQfE4bLODcjM0cx2myv5rKQCjzMuaQP4P3Q==
X-Gm-Gg: AZFdTZdcMMVr/wF9VtJ52jT5EOkK1g6jt54qXO3fDbQyiEOSbhrC9o3bPICaSAzAGkF
	ukYTBCJcNKRXb6pdaA/lZFCZW3qkLQssu3WkZktHKUdWjC++WP/a/5df4wYrWSDRqwcVYEasY1+
	c4///KZM0aFNClEKK2s+95tsH9IBu2HmbHVykGRyvn2HoFIzvmth4U1mMsjVSPzgXPn9rnuyyb7
	TQRnSWxMTWsTu/KQD77quO1ObfWtb7Zy+UX1WHGBTaqiDq06jVMnqUuZqrYKvngO5a6DqXIlN8J
	prBh5afgOi3mBeZZoXatbuYmkGYu/9amgLOu8Od5nWBgsyNARt5NuA6wcMAHNr5yPS6GFOj1zzc
	jwKo0bNYA9PjTOurd8oPPkwTl6WsbhKktPWiNawCDiriFe6seDyCK6+h6nZORRWnktn9LhA==
X-Received: by 2002:a17:906:1e04:b0:c3f:d912:ff8e with SMTP id
 a640c23a62f3a-c513a5ec26dmr2163611966b.16.1796032427501; Mon, 30 Nov 2026
 01:53:47 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129045436.255364-1-atomlin@atomlin.com>
In-Reply-To: <20261129045436.255364-1-atomlin@atomlin.com>
From: Marco Crivellari <marco.crivellari@suse.com>
Date: Mon, 30 Nov 2026 10:53:36 +0100
X-Gm-Features: Aa3M54oxoSRSCoMtWARlKYd39bLZY6M0UI6zPc9veNsaDKmBCmhgGyaZadioQjs
Message-ID: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, 
	bigeasy@linutronix.de, gmaglione@redhat.com, vgoyal@redhat.com, 
	stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, eperezma@redhat.com, 
	tom.leiming@gmail.com, ionut.nechita@windriver.com, corbet@lwn.net, 
	vincent.guittot@linaro.org, mingo@redhat.com, peterz@infradead.org, 
	radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, sean@ashe.io, 
	chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, nick.lange@gmail.com, 
	rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Aaron,

On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> =
wrote:
>
> Aaron Tomlin (3):
>   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
>     parameter parser
>   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
>   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
>
> Daniel Wagner (6):
>   scsi: aacraid: use block layer helpers to calculate num of queues
>   lib/group_cpus: remove dead !SMP code
>   lib/group_cpus: Add group_mask_cpus_evenly()
>   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
>   blk-mq: prevent offlining hk CPUs with associated online isolated CPUs
>   docs: update isolcpus=3Dmanaged_irq documentation
>
> Ionut Nechita (1):
>   genirq/affinity: Confine pre and post vectors to housekeeping CPUs

Feel free to add my Ack in your next version:

Acked-by: Marco Crivellari <marco.crivellari@suse.com>

Thanks!
--=20

Marco Crivellari

SUSE Labs
