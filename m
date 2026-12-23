Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998640;
	b=DOlC6032ALR5lpYqBoDPo9Rsnqiu5hF7diEsOBf+h9y7Py6f120UEqgjSFq3soNogVVV
	 y7L7Kg7LDjCLUCH9Dx0UfuErO2fKdkxmqDj9JuMhldKbMMVKkQz9HVBIrwFdCub+M1s3o
	 BB6F21YFsaLDgSG0hlTic0pXpZxcqooZdyORzgU2W65FClt8CRSlISSSff/u5TXB4C/NT
	 TZ4zt85Nq/ZVtNqk8gZOGCFzxg+wWoYgzUMftqr9wBbvl9xJ6qoARimZvkxhHAUIlXkP7
	 Pa1YFcQi+92p0emUNJjqAic2isPZn6r3V4BxHwPhpJ+q9pbxVSH7wSKK0R0/4bdU01g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998640;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YkHm8l/pajk+zB0aoR0z9OSgc3huVI+I7/HcrG8fX3c=;
	b=2YEP2bd2o4NfrXIppBsncb2KRQjADjqUa0sxDbGWAuYIkr+WcHjvHvuvTvNST0CYi9lM
	 lOV8+87O/gcIshTeXbpoEOEx2wYYwb5oN9v3E7k5V2QDILzeeN0MaFOs5f8Zbk/tfRqwE
	 JhVmNlYFHqDlrt39qzc5ObxjMsOvW1wIlmV4hqIqO1z1nO5TAfHunH3StOT/hjHvtwJ+m
	 ZpcSTLL6iXDePuy0q+xxx0133NQn/G6RPbbCwM6d3b5qNKPUXjAwTtlSKbKOVvetmv2fv
	 Qysg/OpTQ6BjjK6BT4JfnIwC+mh9LlqJ9+FYkyk3osG8Tti8l8w/pFAAnrKI7Mymv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=v7ybzXBs;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F320606A334
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F320606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=v7ybzXBs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797998635; x=1798257835;
	bh=YkHm8l/pajk+zB0aoR0z9OSgc3huVI+I7/HcrG8fX3c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=v7ybzXBsFvsUgKk43e5EWOmJwSqcJs02M4pKEM/JrDTfawKiXTdzJB/pEiv1sTXHo
	 br5p19vKG6KQ0t6HJFWxSpoSMEW1alj9wVI2XUFs08DwcswXIhHWnh3nApBLIXdn//
	 /s3IKfBu7fWGLLZ2uI8+rG91jS9L8his5tpx5s3Vb4SuwClP7yL3FpJC9Fjt8EQs6e
	 nfQ3K8ToYfbCrxd4c1WuSaIrQYxylJTTO96xf8tQ2yDu5JUfrZNe6GFhnlI+qvhGN+
	 8gYz4SHwbnEsJCUUDRj+KF6xD9nAO6ektFrhBJxPHtTBdp4ko+I2TKT/pOgbaxw1Df
	 b8dPQYsreMd9g==
Date: Wed, 23 Dec 2026 04:03:50 +0000
To: Damien Le Moal <dlemoal@kernel.org>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: Jens Axboe <axboe@kernel.dk>, "Martin K. Petersen" <mkp@kernel.org>, Hannes Reinecke <hare@suse.de>, Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] block: handle zone write plug errors when the bio fails
Message-ID: <lT6sJ6fbbHibr646e5A1BGTIzxIynMi_v3xUFdsM0SsMbPH121MaFn7NeyykCLiisRpBiLf5mmKiqo2h4gyhCaRklsL3BBpK3gM-OvRq8Ik=@raidlab.org>
In-Reply-To: <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org>
References: <20261222005327.375214-1-mc@raidlab.org> <79a9a831-cad7-4aab-a309-c73652a6f359@kernel.org>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 5faf98c5884edbef5b880f0c85b4a914078a183b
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
Content-Transfer-Encoding: quoted-printable

Hi Damien,

sorry for the late reply.

Damien Le Moal <dlemoal@kernel.org> wrote:

> I do not think that is a good justification for the change. [...]

I agree with you, I put that in the commit message there after I argued
to Christoph with a point from Bart's v1 comments [1], on why this patch
is needed besides not sending I/O that is known to fail if sent. I see
now that it does not make sense to care about that case.

Also, I found that zonefs does not seem to wait for all completions of
writes sent to a zone before doing zone recovery, is that fine there?
I guess it is because the block layer aborts all plugged writes, but it
still is dependent on the zone plugging and abort behavior, which is
dependent on user behavior. And also given that there are no cloned bios
sent to a second disk, the bio end is not delayed after the request
ending, therefore it is not an issue as the window I describe below is
not there.

> The BTRFS case you are considering here is a bit special because BIOs for
> different zones on different devices are linked together (clones), but th=
at does
> not match your sentence: "the next plugged bio is sent before the failed =
bio
> ends". That should never happen for the write BIOs of single zoned device=
 as
> zone write plugging unplugs the zone only once the current in-flight BIO
> completes [...]

The "next plugged bio sending before the failed bio ends" happens,
because the zone unplugging is done when the request ends, not when the
bio ends (on blk-mq devs). There is a window in which the bio end
happens later, after the request end. In btrfs, before the clone bio
ends, there is a window where plugged writes from sequential btrfs
metadata writes are sent to the failed device, because the bio did not
end yet (remaining count > 0) so the abort waits for the clone bio end.

btrfs RAID1 on two zoned null_blk devices (252,0 and 252,1), where the
write to the other mirror takes about 4 ms. Trimmed trace:

  5.004322: block_rq_issue: 252,0 WSM 114688 () 263488 + 224
  5.004586: block_rq_issue: 252,1 WSM 114688 () 99648 + 224
  5.004593: block_rq_complete: 252,1 WSM () 99648 + 224 [-5]
  5.004822: block_rq_issue: 252,1 WSM 114688 () 99872 + 224
  5.004825: block_rq_complete: 252,1 WSM () 99872 + 224 [-5]
  ...

After the first write to 252,1 failed, 12 more writes were sent to it
before the cloned bio (to 252,0) ended.

> So are you referring to "newly issued BIOs" are failed too here ? [...]

The first sentence ("the next plugged bio is sent before the failed bio
ends") is about the bios that were already plugged when the write
failed. The second ("If the zone is recovered before the failed bio
ends, the late abort fails the bios plugged since then, and the zone
refuses new writes again") was about new bios after a recovery.

> This is not correct, or at least may not always be correct. E.g. ACS says=
 for a
> flush command that:
>=20
> ...for all open write pointer zones, all zone resources shall become pers=
istent
> zone resources before returning command completion without error.
>=20
> But ACS is silent about what happens to a zone write pointer when the flu=
sh
> fails, which mean that the drive implementation may chose to rewind the w=
rite
> pointer to the last know good location. That is what is mandated for defe=
rred
> errors:
>=20
> If an error occurs while the device is writing to the medium in a Sequent=
ial
> Write Required zone and that error is reported as a deferred error (see A=
CS-5),
> then the device may invalidate cached user data for LBAs in that zone tha=
t are
> greater than the LBA reported with the deferred error.
>=20
> A use should treat a failed flush the same way as a failed write: do a re=
port
> zones and look at potential differences between the expected WP and the d=
rive
> reported WP.

Thanks for the reference, I did not know that.

> That does not imply changes to your code since the error for a pure flush
> (bio_bytes =3D=3D 0) will be propagated here. But the comment needs to be=
 soften a
> liitle.
>=20
> > +=09=09=09if (bio_bytes && bio_zone_write_plugging(bio))
>=20
> Swap the conditions here:
>=20
> =09=09=09if (bio_zone_write_plugging(bio) && bio_bytes)

In v5 I will remove the bio_bytes check and its comment, so a failed
postflush is handled like a failed write.

Please correct me if I misunderstood something.

I will answer the part about the aborts in a reply to your other mail.
But I will get to that one tomorrow hopefully, it's already very late
here.

[1] https://lore.kernel.org/linux-block/b70fc3a6-1fbd-494c-a1e0-35d09feac1f=
4@acm.org/

Miroslav
