Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009666;
	b=EQob/4Whbb6Tzgc/rUI4WbUVVVoVoRPFXePJV1yGWBn+1LckE7lkHE7PK2qSW147SYj0
	 rceWi6tov1FFa6LskXp+yexe3mK/5q9HlOCev27strwAJCxC8SStEMPtOkVSPNgjhh+T4
	 Lxct2BXazLGbkfHQq4sZrz1m93rWWXtLbPiFn1FKiR/3Xc/SfOJYo93XHfsaaQgBoWrmL
	 RUSb1CWtu5Jht5HE2npNCmpXt21xx7TMfFOo7lZzPQcti161wEDGYno/2VegrG6+CFQUv
	 baQoYlggrK24BwB0O4vlZ5/ZOpoXKTMFI46dASJ4/v6WiPD4tqfY5qBqKm4ZoAhG1lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
	b=k576VsmPcMtHn6dD4J2sQoJYxJIAHm4OivlI+P7KzarW9gwUwaC19V4rJ2bqJoQCJRJ+
	 OojmgoH5RxFWtf3GySi9OkFF043KB2GVrK4njK0UO5TshpwdmFbnuI2O2w+u49FlXChJD
	 TfRJavlVrcOrjqYhuePqtOYWrs27BXuqbP8LACr5PGw6dsskIw9WOvhu0zhJ9i40NWXpN
	 LUkE6IK9Hk2vs8ETfAaKg28B7h3bkiYUfP10gHCMEML3l+/u20oGeWhkTX76IUXghmmY/
	 7YdGwp4XE9/tynABkVlAH9b8b7YTd0qB1JMtweLErrI7HSFyM5pBE04GlX0f11uYxKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43C4606A32D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E43C4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVPyvtLZ
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so206281266b.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009664; cv=none;
        d=google.com; s=arc-20260327;
        b=FG2m2FB2j5rJ1gQWhxdbXLB9+kej2KVhHxoYhZ3HGELjcsOEsZ0P3vE4JvIwQFcbqS
         sGTW1MzUL09NzL1TF6SoA3a0XYBBJQZBVh+zh9O9DSz+oHGv/4Xs9qzYU/1TKBa+pQFu
         5bMwZhxXFMt4OHxrGPu8Ng5qv0LIDwJohAw++3MqvR9xBKZtZrNqzAEEDZv0L9WyLsQG
         xRQ1Z6IfNqWMsLaaQcQ+VpyvfttSvh3OXbxgam/ANg1OQiVUThyCXhjCREOU+fiGqXHd
         e5KzPXPBv9TRRGly2zbqkT648y2QRVGZ8o3GMXdj0cwm8GRSnXzpo7gPQFHZC0+m//Iw
         +T5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        fh=szV9OLevZiGdrM/eZ7jYv4XdexfkZQnloBBVz+93naU=;
        b=XcTri5QS39d+qNlsB6OjLbfDFNfeP7e9TAdkl6Cg4wXPLFQA33+lokSjF5pj+5CR5h
         cTjKnMm17204XNfPLpxfmtI8GfqTR8Rj5USRZpBct7ryt2B19Qnky+WUk7Jdw4QntIys
         q50bh3dbjRikWCIR8Vi4bpHjfz1ipb9X0iMKPpsCMOegF6iiTa6Puc8l19K0l+v3ovto
         rO1Y8tAbbgj7KWeF/Jz6hjYpOXRcBzI8dpLca82doklC9z2fi3gAcuXHyIPi6c2K6JNA
         wB/IJ9Kf/FnPOnG9bFHy7Xrk+6+jM5HAW8Cc0A3M+zNLPWmqyklRpyCH5zTeNIuQBltu
         zQ9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797009664; x=1797614464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=nVPyvtLZwdidl3yU9FTvZPZSrVTx8GyReQ0r85GRohFbyfgcCQWX/6sorhOdRVBUuM
         fHaU+lKbaM24W6AuXcMeU114WDlHGuMlWu8tep/PGyXRuC753b7ADCbLtd4zP4jpMGAr
         UW9hyzJKxtp0FA62997qGVpxAO6vJmWWgj/zJvpShHm2E4EElRNGxNxeH/x7lwi34Zvv
         QKZ+2ceKt/UpvaGS/RoqFiGaUaJ8J1vyyOWwYVBNJxytG8pwgV5XcEmXo+4urRFJZSQe
         HXAbXe90/G3cOk2s9DADQLqATEMuiE7TnxGK0ASYC3/RQuOIqo85WzrIW3eza+U6zMl1
         nn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009664; x=1797614464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPP30yqTW+1ffRHvXRR18JjpBIwisJfuJXd62cKqk0Q=;
        b=VVOu67ZUnhEMJ9sJlMU0Kt8c6l0D1BHi9n/mXguTPB7IA68PNyt1bfVhjPZaQ4SKDP
         dvdDT7Ou7NvwaOvvEHrrMLHluZg8RtYRJd9f2BWe4xwjQ88dLpuEkqvjhGp+PnGiUJWF
         XRYXxNB3mkcgw1X7V1rfHJmwG1gSsaygNYxP8px57K6OSYZn0Y1Vo/LSX5KycmnXFHoE
         slndGGZwjxB6jGKkHKmFKIje+PwazeG4EgzHFSiK8zjlCS7uCJtQIOAql4AOqnCIawJL
         hksGznlzQoG3YwzNYGiLKfi7mbxd5bJAJLh45R6PTxEa75+gZVTUt7+JaNJmO0P6ZXhU
         MTlg==
X-Forwarded-Encrypted: i=1; AL+hErGgk8cUoWlsLsMZ3+/zBeY6tPbY55WC3pgWQaBZRiJoC31MSCEpjXKjXRPYJEHdnkMz7LfY1qlgNd7xEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdcITux0h8b/hyCMiwgdoMOoScg9T3fK96GSHennTCrpuQwGjz
	hAxbJPoWooVKsAD02e66HE51Uq+gBtJwRFq8Sqtj8NjwYrUZX4XPYbFhPjEymmHz/etl4ae7jub
	2F8l0fdim+lKqDUNgbqMAuwSX98TUlxaYNPMQHcRP
X-Gm-Gg: AZFdTZc/4U2aXk+4gNaAGVZjZFK79GeI9Z9RNWYFf7hOJlfeLNUDLVeuKU2p3Gmbkdf
	XEA9CY8Vz6etSsRNdKjWQT+rJnJAtD3hseO5ce/YYQvZ4kP+zco3HK9XV9/3jKUE59uT+C+8AnO
	Q4s/NXO3grXrajkp0TaWScCbbzG3Pi6heeqww6D9zjwWbeGYgELrZNH47JwWvTg6z4jXEdTMioa
	BI+itpw48aHNT01dvDyvHcwDt83DHfssR0b2Q86YCUsHEndIaKJ6aidut6TzLtEz+6v2FDeVwWe
	oot3RwJH1FEd9cw94us8BvjaQtSa2vEBeUqavYb3O+JjKy2vi4Bfb9soNrRAKrDAmQQLjcTCl7P
	Vr8BJnwXQZoYr83hRHG5t+SOo38noVRLy3ngrzqFRFk7DVQdphReSPBxHitDhU6zWbBJ73im65E
	lSDlL1fQxQOtrq8a6co9WLcXn+qEky0SRM9pwqrvQUV2kSyuLzt/asMIOLXRazFrkHeuhjBMlru
	17Gtpnyh6S8htjyZNS8Qwl5LS1KgCxZfA==
X-Received: by 2002:a17:907:3f96:b0:c55:85f4:842f with SMTP id
 a640c23a62f3a-c55d11fe36dmr222304966b.30.1797009663642; Fri, 11 Dec 2026
 09:21:03 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com> <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
In-Reply-To: <20261211163818.108a6263@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 12:20:25 -0500
X-Gm-Features: Aa3M54qsjHjxTqzYDoAfcbGz-mGBEzhz0uwi-ren1SKLZ8ymQQYO8R77pdsZHUk
Message-ID: <CADrL8HVhn9aTT4v9-QuAfbRbyo6M_iAqBAym0xDwUEtsrUHfSA@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: David Laight <david.laight.linux@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:38=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Fri, 11 Dec 2026 10:32:26 -0500
> James Houghton <jthoughton@google.com> wrote:
>
> > On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> w=
rote:
> > >
> > > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> > > >
> > > > If we could make "runnable without an mm" compile-time enforceable,
> > > > then I could get behind the static analysis argument. might_sleep()=
 is
> > > > a useful preexisting analogue. If might_sleep() could be made
> > > > compile-time-enforceable, then we could make the current->mm check
> > > > compile-time-enforceable too.
> > >
> > > I think I'd also prefer a compile time option here, but perhaps
> > > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> > > turned off in distros and mostly used for debugging, while
> > > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> > > and by kernel/configs/hardening.config, though the default is off.
> > >
> > > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> > > itself, as both the current->mm check and the object size check
> > > deal with runtime detection of usercopy bugs that can lead
> > > to data corruption.
> >
> > Putting the new check behind a Kconfig (that generally =3Dy) makes sens=
e.
> >
> > CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> > on failure (and its checks are more expensive). I think many
> > production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> > want the new check.
> >
> > So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> > EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.

I hid it behind EXPERT because the new option would just be an
unnecessary extra decision for most kernel builders. It's a pretty
obscure safety feature that kernel builders won't know if it's okay to
disable.

But if you really feel strongly, I could remove the `if EXPERT`.

> Can't you just make options like HARDENED_USERCOPY enable it.

I suppose I could make it `default HARDENED_USERCOPY || DEBUG_VM`
instead of `default y`, but I quite strongly prefer `default y`.

James
