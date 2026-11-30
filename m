Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006277;
	b=eBQ0fpPp2gXZPL5XN4Z1ZEJClVFSzDgjz1JOD/LFHYncI+oUz3/ZJ3IbRDpnStn/v8vK
	 YXtizB4ROzOmCQr3Qe/St56DPOKMnuBzjp90JIwrgIlS+IDDp7MYpK000akULS8whLidj
	 nmXlZCCa8hgzAzaEUMjZ4P3RJDWRll3s1np0TZ3jR7aUulALHix0BNuoTHqKzBkupMy0B
	 FPprnrADelvT/gnlSCwDNIj8IyRENff6e1IjN/jf6RmKF6j2C3Jo5aXMkdNANXQky1eHq
	 UBTPqlgAJ4uDY4CrQxt4qsShRsCgcIAu8gd18a+uEyYl/IQ6B0zn+24FB47ICZGK+bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006277;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MIME-Autoconverted;
	bh=U2mD9oe+1b7GPeQHBTbH96fa/G/2NQyXz9X/BpNAAyI=;
	b=3zVLdKuMfZ68lFWZ22QG3wLqYFX8gBZd4jJ89kLs/y5KR37BqKl2ruzRi2sBLUY00Mob
	 +iv2EaG1M9TEqjsD0eYZN3fDarsTZea6vtyB1IePx+/UEaFVfAeXp5KOv0xNWt8eYJwlI
	 VHOj3m9z7eHLa7iH/IR45vfljtoY0xPKn0ngIH5fuI9nLGi8Ri8/1lfNoB/gIRRJbRlZp
	 TrK1k7LcJic9luTbTXZptZceAPyyiai9fe/Bo4BBFDe3O2jG+5PIrJVZ704qC3B0fY1bt
	 h8gX/OuP1BgNYL8bDAEwU6LNeI063ZTMd38WGpXw+uw44p5Fxh2Or6eQvU2Uu9fiNPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=TfXST9Qc;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=2JYxSiet;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C8D606A31C
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 02:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C8D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=TfXST9Qc;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=2JYxSiet
DKIM-Signature: a=rsa-sha256; b=TfXST9QckeCsOU8ctoNANfCEqzUwT/FfysYQoy2MOTcSMkvpeVBcbzJLs2tYI47sq+15YhsoP0cvbXSXaUGDEvWmzHZJMPak5ICTfqxxO1Es32vJcDo3czF75I0mpVgSTwznw8PNIVHJKkzoXo7b2lybZYTakMqy8EUg4Ysihj6v84ZIAbtSxMEBj2uQFJmE8wgX2YB2N7Qg85g1imIYPXa/G0VHuW+ZTG0z5R6CvxQDeWTd5XocvhwTaVF1ii0yjFzNsp5AT3qwYjOBxBHe/hiBnC3JkBqK0u/5kvGf3Sp3fcA4w/cg3Eg1B9nruo3WZrtT32nI8+EaL9f3nXmDpg==; s=purelymail3; d=atomlin.com; v=1; bh=U2mD9oe+1b7GPeQHBTbH96fa/G/2NQyXz9X/BpNAAyI=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=2JYxSietKdhB+vqV7RDG1DXLtAhti3p0FKNCCmDUZcRQBGwLfl0IZGfHICmdK6ZU6xkp/z4MeD04mPU5mXBldAEm8OmQ7PlXVhpPKhmeTVebaEZxowwwmX28fiSgDJfFokSEYZaSG+erXkoF6fDQpItqfmPEY+eAcpNDO45pu8KQrSbMzYJY2vUZo31yrREGim6YQvgo5DiyfhAoIAHjzwCVcrraU9IGKrI1k/txb4dMA6TDLgE+TJn0FLzf8+8VTa7ADz7OhQFm2jy2wYN7VUHptRjGazbcPq/T1FxJKEYosHXZks7z/h9Zbk51f2yfADUW4362zbk1yIKtuhX7rw==; s=purelymail3; d=purelymail.com; v=1; bh=U2mD9oe+1b7GPeQHBTbH96fa/G/2NQyXz9X/BpNAAyI=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-block@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -390926910;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 02:36:55 +0000 (UTC)
Date: Sun, 29 Nov 2026 21:36:55 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Frederic Weisbecker <frederic@kernel.org>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, bigeasy@linutronix.de, gmaglione@redhat.com, 
	vgoyal@redhat.com, stefanha@redhat.com, miklos@szeredi.hu, dwagner@suse.de, 
	eperezma@redhat.com, tom.leiming@gmail.com, ionut.nechita@windriver.com, 
	corbet@lwn.net, vincent.guittot@linaro.org, mingo@redhat.com, 
	peterz@infradead.org, radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, 
	sean@ashe.io, chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, 
	nick.lange@gmail.com, marco.crivellari@suse.com, rishil1999@outlook.com, 
	linux-doc@vger.kernel.org, linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, fuse-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v17 04/10] sched/isolation: Prevent out-of-bounds read in
 isolcpus= boot parameter parser
Message-ID: <qqefy7igvkojp7dep5c24g6p4y3oeu5m5essjghdtzbysmlkxe@tfbwuelgvbev>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <20261129045436.255364-5-atomlin@atomlin.com>
 <awydEtc72pVlMgip@pavilion.home>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <awydEtc72pVlMgip@pavilion.home>
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

On Sun, Nov 29, 2026 at 10:45:54PM +0100, Frederic Weisbecker wrote:
> Le Sat, Nov 28, 2026 at 11:54:28PM -0500, Aaron Tomlin a =C3=A9crit :
> > The "isolcpus=3D" boot parameter parser in housekeeping_isolcpus_setup(=
)
> > contains an out-of-bounds memory read bug when handling unterminated
> > flags.
> >=20
> > When parsing the boot parameter string, the logic expects flags to be
> > comma-separated. If a user passes an unrecognised or legitimate flag
> > at the very end of the string without a trailing comma (e.g.,
> > "isolcpus=3Dunknown"), the strict strncmp() checks will fail.
> >=20
> > The execution then falls through to a fallback for loop designed to
> > skip the unknown sub-parameter. This inner loop consumes characters unt=
il
> > it encounters either a comma or the NULL terminator ('\0'). When the lo=
op
> > terminates due to hitting the end of the string, the str pointer rests
> > exactly on the NULL terminator.
> >=20
> > However, immediately following this inner loop, the code unconditionall=
y
> > executes str++. This advances the pointer past the end of the string
> > and into uninitialised memory. The outer while (isalpha(*str)) loop
> > subsequently evaluates this out-of-bounds memory. If the adjacent byte
> > happens to be alphabetical, the parser will continue reading garbage
> > data, potentially leading to undefined behavior or boot anomalies.
> >=20
> > Fix this by adding a bounds check immediately before the pointer
> > increment. This ensures the parsing loop cleanly terminates when
> > reaching the end of the boot parameter string.
> >=20
> > Fixes: 3662daf023500 ("sched/isolation: Allow "isolcpus=3D" to skip unk=
nown sub-parameters")
> > Cc: stable@vger.kernel.org
> > Reviewed-by: Valentin Schneider <vschneid@redhat.com>
> > Signed-off-by: Aaron Tomlin <atomlin@atomlin.com>
>=20
> Reviewed-by: Frederic Weisbecker <frederic@kernel.org>
>=20
> But this should be sent seperately as a fix.


Hi Frederic,

Thank you for the review.

I will drop this patch from the series and post it separately.

Kind regards,
--=20
Aaron Tomlin
