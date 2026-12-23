Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797995791;
	b=x0Q15/n9uGPo1QWCoSpHbVNELleMbaaYqUmXqUAn9Co7ByvJlB1iloEvPfmCTMA74PqY
	 9q35zexJ0M2BNMvPI/08Iqb3+G7PyA3hCPcvu+kttq9TzX8t3eP2dBoeleuXkh6RqIFNN
	 Gv0WliA8U7HXlRNCxPWbJgTH1y6Jkb9NsKsjJtN8DuaSFUnHd9E0gW3syMK92gDReF68h
	 gPeC9lghM+lxCyKjci3EzajnzkBPrYWxOEluecqK0IW6qtoz1aJQ/siaHMzQtT4W/QeGn
	 g7SxdG3dRSvqbFvyRrtPpqpbZWjUx+PSLt6BL7JVC8vuLLmNRRnzLZBQ2PxnIcw/egw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t5m3jpTmnf7I1io+EYsNSklgEUvY8WgKQOFPOgnrMYk=;
	b=P2xmkDU1khWFAY3hbuIguhJ/YUzjtHUDCWemSmZPaappiH9w9RBY/YovWj2RR+Fa/q1E
	 ZzhdR0BSOCCRioG5d08wUvHN9Yf2WlB0qoCj/3jHQ33+MVWmrkogVZmu5qy+I3MzWPi1n
	 7YSFieMhCGr12V5mohpvvO2MNCJVV+tLj65A45P89C7M/GbzIVZl99TC/4Vig3QzaBSwQ
	 ZVlhHbTPOc0mOzkokxWctYbCfxGGkgEAL9qgptcplCWit7EWH9SfGZq+owsHqL9Jg8rAB
	 NRQGgdnqivpEGVy+Y84fJC2rRokKSrbBhHid1v45Y50wIQXx2VOcdIJGUdbvp5UjTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbfEwIlb;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E228606A333
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 03:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E228606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbfEwIlb
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb73499772so879603a91.0
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 19:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797995791; x=1798600591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t5m3jpTmnf7I1io+EYsNSklgEUvY8WgKQOFPOgnrMYk=;
        b=RbfEwIlbDgwJVfRVDqyByjIHmCVL/n2fhELyytj2cwDe9Wo6rOsAEnJ4uDlpr6J2Ci
         XKRReJd9kq6JhpjcjHpQ7UrGNQTVXOs8UDlH4pMKFLR8W7R/DMi6Im9MMsjV6nnVeFRG
         LNhWUwJ2paLdTctkJ97EfFQWFOXR9X+VX+B8qS3Afafn5255StmAbArvciALNR45Xn+C
         LbjWDOZh5VFXGP+Qlb18FExd2qRGWQjmkhJO38QrMK/F94uZ/AR9x0qZmlC8ptwfrSnb
         tCNQFXVymLlOIUvsVy2npcLX+/4tfBfIECC2BVSaz0XPClOhoW4HZNH1bPo8E614iaZs
         l7tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995791; x=1798600591;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5m3jpTmnf7I1io+EYsNSklgEUvY8WgKQOFPOgnrMYk=;
        b=j8ME0+hJ//GhQIGr0T8Tkdmr7c5fyFH9P7e8c1E+074Rl43RT96y+0i99dFOJ3k1L3
         uohsahy46M4gEB3FqAnl3YOQeuudfyShssR+zi6TyIAm7pH30LyLGPXopQlUlVTShZRI
         IBiS5Yr8vpIvN2xVK452xk65n+m/cBc4btxJ+t3jgal11EaB74I1F442e/zDW+DQ8k5A
         F1Kky9jJbaSJE4TrK1EqniM7JyrOHArI4w+wvty0smATqs/3UtrKPvluoFTqoQKbrb2Y
         lmoz4FoAPuAC++08Kv1h/ubvgj3suEVJyHNe3XMiRy8bl+UTGPLEOOMWwMHRQdzoFthb
         xOSQ==
X-Forwarded-Encrypted: i=1; AL+hErGhw8DjN0TLhHPhwjERkS4M+NDgMyWoJTobGxyejAENRYiJvu6V4G1A8brA+eSXwfsKMJdJBbeZk6/bBw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGObiE+yIvyXRx9NUGVy2I/JvIGBXjbdKMqQq6A1Qhb5ubqb0Ig
	t69oHYn9yZTq9K7kglB5hGboopcY5b3NmTlRQ3u8YOKsFlmfcbnvqeDv
X-Gm-Gg: AZFdTZe27IaawK2sj8qmVwDhOrlvbOF3ESyzJGdYxPwpmH825OE3MIKkrk4AVRuB/ar
	TggjVk8hIvCE6CGGblVbKM8pxtJkdl+n1MsAlsrfMe+Ldorv9RJ/k78TFMZbNI2YhKkdQTwjdzi
	IRlhsC414Fdg61yrZ+4x+9b9T0N+zb/lRtUDWdxUqSVK+ajYPyKjUA9nzZJsafVSL1dD8kvs81G
	j4ucV1cPcvRnYDdoJ921hFbxEwh9peVlfE7cGLHVdnri2tWzhxf4uKWjiSXapHK5crYWm5wSxmK
	n7gzvx6Q4GN0AghQVqhr9ugiQ8pdbKPso45ysHrSGVY2qnN9NsQhoARHa6SXISuXr/TVYgARoHW
	W5hDQdx9/Ia1w4SdM2+wC65lH9aMyeuTT1xmmstnHYgyEcad+ElrxcKJyHS9XJRrAaBY86m/8nK
	VhX2fK2k4RVqguK93j3esoLclKYn6TbKcrJSKs2LywCGsJlOAGiZtoed2h1r5EnQrySZtOYIzyK
	P4jc0fEp0eh0KjOREAanE29UDyjVKcqKu9HrnTHteEn+EgwcdNg9hZxPX6u2ckoJJsP4mTFeYvo
	Bc1ExlmI4o8nmBfNYN6ChDgddXMnEDb5PSqS0aRiKCPeGbU10Y+nZJzZcEmPUhog6A==
X-Received: by 2002:a17:90b:1c09:b0:3bb:8308:2d47 with SMTP id 98e67ed59e1d1-3bbbb438c24mr3898704a91.10.1797995790569;
        Tue, 22 Dec 2026 19:16:30 -0800 (PST)
Received: from jm-X870 ([2001:e60:112c:7e44:d170:748f:54de:f870])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm9555405b3a.16.2026.12.22.19.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:16:30 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bart Van Assche <bvanassche@acm.org>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	lsf-pc@lists.linux-foundation.org,
	linux-scsi@vger.kernel.org,
	linux-block@vger.kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Avri Altman <avri.altman@wdc.com>,
	Bean Huo <beanhuo@iokpp.de>,
	Hannes Reinecke <hare@suse.de>,
	Jiang Jianjun <jiangjianjun3@huawei.com>,
	Andreas Hindborg <a.hindborg@kernel.org>
Subject: Re: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and SCSI boundaries
Date: Wed, 23 Dec 2026 12:16:22 +0900
Message-ID: <20261223031622.197626-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121929-emboss-arrogance-86d4@gregkh>
References: <2026121929-emboss-arrogance-86d4@gregkh>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
> Below is a summary of the problems with attaching a standalone UFS
> driver directly to blk-mq and bypassing the SCSI mid-layer, ordered
> from biggest concern to smallest concern.

Thank you for taking the time to review the code in such detail.
Your comments on recovery, sense handling and what we still need to
test on real hardware have been particularly helpful.

RUFS is a proof of concept for a UFS driver that uses blk-mq directly
while keeping the SCSI command and response semantics required by UFS.
We posted the RFC with only basic I/O working to get early feedback
on that design.

We focused on EH and PM in the proposal because I thought they showed
most clearly where SCSI and ufshcd have to coordinate. I agree that
the deadlocks we cited don't establish a need for a separate driver.
Your replies made me realize that we need to look beyond EH and PM
to judge whether a transition could be worth the cost.

On Sat, Dec 19, 2026 at 12:53:02PM +0100, Greg Kroah-Hartman wrote:
> On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
>> - Block device paths: moving away from /dev/sd* (and /dev/block/sda*,
>>   by-name symlinks, Android fstab/vold, and udev SCSI rules) to
>>   /dev/ufs* breaks existing userspace and boot configurations.
>
> This alone should be a non-starter.

I agree. A kernel update must not break an existing system.
If the block device paths change, I don't see how we could preserve
the full userspace ABI. RUFS cannot replace ufshcd today, and I'm
not proposing that we switch existing devices to it.

The experience with ub shows how much of SCSI we might end up
implementing again. Even a successful transition can take years.
The old IDE driver and libata supported many of the same PATA devices
for over a decade.

If a separate UFS driver ever proves worthwhile, we'd still have to
preserve the existing userspace ABI on deployed systems. That could
mean maintaining ufshcd for a very long time, even if new platforms
started using a different driver.

Given that cost, shouldn't we start assessing now whether such a
transition will be necessary?

On Fri, Dec 18, 2026 at 07:17:58AM -0800, Bart Van Assche wrote:
> Linux requires stable userspace ABIs, and UFS has a large deployed
> userspace ecosystem (Android, ChromeOS, automotive, embedded):

The more systems depend on UFS, the more careful we have to be about
compatibility. I think that also makes it worth asking now how well
the current design will serve those systems as UFS evolves.

In the original RUFS RFC thread [1], Bart Van Assche wrote:
> Huh? As long as I was attending JEDEC meetings I insisted on using
> commands already standardized by T10 and *not* introducing new commands.
>
> I do not want to give UFS vendors the freedom to introduce new commands
> without coordinating with a standards body that has more experience with
> the introduction of new commands, e.g. T10.

I fully agree with your concern. Vendors should not be free to introduce
their own commands without coordination with the relevant standards bodies.
We should reuse existing T10 commands wherever possible, regardless of
how the Linux driver is implemented.

What I would like to discuss is the evolution of the standard itself.

UFS 4.1, section 11.2, leaves room for UFS Native Commands but defines
none. I'm not suggesting we implement support for undefined commands.
Even if JEDEC defines them, that alone wouldn't justify a separate
Linux driver.

But as UFS finds more uses beyond mobile devices, I'd hesitate to
base the long-term design of the Linux UFS driver on the assumption
that JEDEC and T10 will always evolve in step.

Given your experience at JEDEC, I'd be interested in your view on
how much effort it takes to keep the two standards aligned and
whether that will remain practical in the long term.

Even with today's commands, we have to decide which layer should
control what gets through during recovery. Normal I/O can wait while
the SCSI host is in recovery. But if the PM path holds a lock that
recovery needs, waiting for START STOP UNIT can cause a deadlock.
ufshcd sets SCMD_FAIL_IF_RECOVERING so the SCSI core can fail that
command instead of making it wait.

When ufshcd sends a NOP OUT to check that the device responds during
recovery, the opposite is true. The command must get through while
normal I/O is stopped. ufshcd uses a reserved command for this and,
after quiescing the blk-mq tag set, reopens just the queue of the
pseudo SCSI device.

These are reasonable solutions to real problems. But keeping UFS
under SCSI has a maintenance cost too. As UFS evolves, how far
should we keep extending the SCSI core to accommodate it? Is that
the best long-term approach for both UFS and SCSI?

If we eventually do need a separate driver, how much harder will
the transition be if we wait until then to start evaluating it?

I'd like to look at that question now, together with the people who
have built and maintained UFS and SCSI. If we can address these
issues within SCSI without adding unnecessary complexity to either
subsystem, I'd be happy to work in that direction. If we agree that
a transition is needed, I'm prepared to do my share of the
development, testing and long-term maintenance.

Would you be open to broadening the LSF/MM/BPF discussion along those
lines? I realize this may mean rewriting the proposal, and I'd be
happy to do that.

[1] https://lore.kernel.org/rust-for-linux/94ee6bd1-8126-4a99-9b9c-d58e16fd9d9e@acm.org/

Regards,
Jaemyung
