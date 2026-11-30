Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058162;
	b=iWKxyuWrUX9TWGdoG5QRUcnwxqnM17NJl5UuEXO8Atch7JwEdUBYsGgR5zE1uf0Sctyi
	 VvOXS7Xrt7NMoh1aZXA48plXFLRDNl81WWbk0VB/W4d+F0Hiu8TXM4Au2VGCGWoz59akN
	 VFb9ksg2FdX/a79790toV/EpCO8tF5CxFq+iVd3CkBuVBL7PZ9nrm/FU6QHQUckL0UwyU
	 8gMS4tZ7B8xJL3XPJbIrF4JZUE5uB8Hou2RaAUyRpn0U7DqGKFXs0tyKUVMH9viV2QF7q
	 ejCvnSQnW1Rafc6K/IPWXSXjiTrwphawyw+ZaIncTMEfG+bQIGWK+a1xCxSkKLTIL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058162;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MIME-Autoconverted;
	bh=H7c5rPXN2TPoVkcFwMVpvmRgIxVqBZNfz633GbsdAsM=;
	b=CwfGj/xFhVWeJcQQz5TX74Age4Ah4FXC4E6n72VMpvrQTT9Gw4EowT2dHSE7CDAIlZXl
	 3qaYLxUbaaMslHf58NGKaDD73uusWD6fnLCCiqiYpOQBWVXL3FxlX8FkVcvSzI0mkr34R
	 ZTuVe18s74ngwJQs0F1MBJFUHWaLp7eGlsrxYalLIUmLOBYy9iL3SZTAMpoBYwdtCIHcV
	 RB3Cts9hUl0k3QO9EPlNqZ8nLFvpj7Stli/ExwsXfL+pCWUKGlwzAmtB/3qFH92giQI3j
	 xbuACgcfFgbgEz2Lw00Yr3HMUU1XxXt4/SYz7rYvPxj3xNF/h+P++FYSdqxkJ+DlDJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=hxmAv9Zd;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=kv+oDWAU;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44385606A31C
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 17:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44385606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail3 header.b=hxmAv9Zd;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=kv+oDWAU
DKIM-Signature: a=rsa-sha256; b=hxmAv9ZdnrYHMaeYrUTC9Z1PA/Klxb1PrkparjSjJFusohSVbelVPSr62rqTWshLWkTnbmpSbCG7WIn7FqyCsvcHZYQdn0wBx7dQqNiPBcWNjpmCj1MlSeIJjAxUrys3e2lx4kDtWDeUx04mqjuOBjgGsbOFJ5FDA/K7R3j/eST3Sri8QttAHcokUWNVG4SUm++0INBXEWwvpqmwJH174y56MK8MYKAFxX4SpTXkrb9yK14sW5K9QTpYTPMuVR3z3PbZQddcIaIfhPHkreVeA3zNutD23YSpoNfMjZG2K657E+1EZIULcgLpLDVdyieq3N7oAGOOMxpvasYOKQir5Q==; s=purelymail3; d=atomlin.com; v=1; bh=l0oOO3dC4ZtpfS/7LkhVFGPtXJTMoaPAqNTg9qFViT4=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=kv+oDWAUCJmAajUct0iJsHg7jdddZyXa+h4yASMkvjeJzj54+DQD2AMtY47cAqT12EKohTNeFM+YdqQeZ5S0+MWZSMkr/POtL9TYId0Ud7oCWerGcZSZuikCKIoWMxFnBrkNV4Cd/EP07112YoiSp5ItxRgcY7LyTHJexXasTt5PMNouyUT5MA0P16YM9J7ow4SUCQ57aQQEufy0hpLIwzWd52+XR6oxuP8iLq3ARfEGqzZshhRmj8gnPPQ1/5ISGrab0dpzLNY0bUC5yP7kfloNsv5zwUvTOqPTecrmlFfHrO4KTU/88nJVQcz59Q9Rn+iXuer97uojTbQ27PRUkg==; s=purelymail3; d=purelymail.com; v=1; bh=l0oOO3dC4ZtpfS/7LkhVFGPtXJTMoaPAqNTg9qFViT4=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-block@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 223663431;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Mon, 30 Nov 2026 17:00:13 +0000 (UTC)
Date: Mon, 30 Nov 2026 12:00:09 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Marco Crivellari <marco.crivellari@suse.com>
Cc: axboe@kernel.dk, tglx@kernel.org, aacraid@microsemi.com, 
	James.Bottomley@hansenpartnership.com, mkp@kernel.org, frederic@kernel.org, bigeasy@linutronix.de, 
	gmaglione@redhat.com, vgoyal@redhat.com, stefanha@redhat.com, miklos@szeredi.hu, 
	dwagner@suse.de, eperezma@redhat.com, tom.leiming@gmail.com, 
	ionut.nechita@windriver.com, corbet@lwn.net, vincent.guittot@linaro.org, mingo@redhat.com, 
	peterz@infradead.org, radu@rendec.net, akpm@linux-foundation.org, steve@abita.co, 
	sean@ashe.io, chjohnst@gmail.com, neelx@suse.com, mproche@gmail.com, 
	nick.lange@gmail.com, rishil1999@outlook.com, linux-doc@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v17 00/10] blk: honor isolcpus configuration
Message-ID: <hzd7pw7wpspc5tqmrrke3j2gwonfikeo64maafnfuzmwazwuz6@3w5sruukme46>
References: <20261129045436.255364-1-atomlin@atomlin.com>
 <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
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
In-Reply-To: <CAAofZF4mDp=3_AVNktzaKQhqk67Vy5FO6U8QhisPzZ9eSM+tXw@mail.gmail.com>
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

On Mon, Nov 30, 2026 at 10:53:36AM +0100, Marco Crivellari wrote:
> Hi Aaron,
>=20
> On Sun, Nov 29, 2026 at 5:56=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com=
> wrote:
> >
> > Aaron Tomlin (3):
> >   sched/isolation: Prevent out-of-bounds read in isolcpus=3D boot
> >     parameter parser
> >   virtio-fs: honour isolcpus=3Dmanaged_irq in queue mapping
> >   genirq/affinity: Restrict managed IRQ affinity to housekeeping CPUs
> >
> > Daniel Wagner (6):
> >   scsi: aacraid: use block layer helpers to calculate num of queues
> >   lib/group_cpus: remove dead !SMP code
> >   lib/group_cpus: Add group_mask_cpus_evenly()
> >   blk-mq: use hk cpus only when isolcpus=3Dmanaged_irq is enabled
> >   blk-mq: prevent offlining hk CPUs with associated online isolated CPU=
s
> >   docs: update isolcpus=3Dmanaged_irq documentation
> >
> > Ionut Nechita (1):
> >   genirq/affinity: Confine pre and post vectors to housekeeping CPUs
>=20
> Feel free to add my Ack in your next version:
>=20
> Acked-by: Marco Crivellari <marco.crivellari@suse.com>
>=20
> Thanks!
> --=20

Hi Marco,

Thank you!

Kind regards,
--=20
Aaron Tomlin
