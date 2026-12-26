Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.208.145.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297539;
	b=m6+xd6BFm5Vzv8UswG0ECSbrxf6QDfvBC2Nwg6+yEFa3yFGcosjygpX5Nx3ihW4wggo+
	 adptxI+TcVdoKIvH39lwU8XjP25TNpD7CdpdUWJSXMihH/85HOr0wxo/N6RrHshVoDMdW
	 n+bDEA7UaK9pMdjQv5rz59NwLQA9JiPiBDmIq0yXbjUYsMNFRQl3kggKy4s0zcPNDou+s
	 OFcwrqbxgxOAH0KqNGVFrjVJr1+VjGNlTGXvJNPycV63R+NyKNOrSoLqL72sfsJ15ChTI
	 8gA+0tJEsyZMvBsta/i4vevUjFoNEiCqPn16uyTPCj6sjrFhTQMEme4uAc2zzyIwadQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297539;
	h=DMARC-Filter:Received:X-Titan-User-Uid:DKIM-Signature:X-AuthUser:
	 Received:Content-Type:Mime-Version:Subject:Feedback-ID:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-F-Verdict:X-Titan-Src-Out:X-CMAE-Score:X-CMAE-Analysis;
	bh=JJidtN2ZNDY+/n2UzjLtSeEjWg+P2BdhsCRb4SzYAoA=;
	b=AUJxMEEdAWPMWlewS29En+prbr1sTmCkGSxce0AxipoezHwd8rDtJOyJihyAPIQEV0cB
	 +7Ho2fuQpei4UxjD4hiM1PdovacBcC9T8GZD7rpWUp4MGHCaHJxpCjRWb132BslXfRFc+
	 Zt/MdXuXJujgaOrhoD2HGLK8oeEi7PDhx9OcHcZWfek0hbGrctuVUw9pPeVG6B0iDNtxk
	 15v5r907wBtvlcBr9zyyBvwoQ3l3OcAEr9E9vLpr+VHAdSDl7g3/MSWZLn0s5XPrvpq0t
	 7VjivAf046hufPzxbrj7jzB9wpTYhVxIPTP9r+xsrrUEwbeaeweAycv7OafW9j1jgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=coly.li;
	spf=pass smtp.mailfrom=coly.li;
	dkim=pass header.d=t12smtp-sign004.email header.i=@t12smtp-sign004.email header.a=rsa-sha256 header.s=titan1 header.b=Lruv4yFj;
	arc=none smtp.remote-ip=54.208.145.58
Received: from mail121.out.titan.email (mail121.out.titan.email [54.208.145.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6373606A31F
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 15:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6373606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=coly.li
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=coly.li
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=t12smtp-sign004.email header.i=@t12smtp-sign004.email header.a=rsa-sha256 header.s=titan1 header.b=Lruv4yFj
Received: from localhost (localhost [127.0.0.1])
	by smtp-out.flockmail.com (Postfix) with ESMTP id 4jxQrr5dfVz6tlJ;
	Sat, 26 Dec 2026 15:05:32 +0000 (UTC)
X-Titan-User-Uid: eyJhbGciOiJkaXIiLCJlbmMiOiJBMjU2R0NNIn0..pQNPCnl5jtx19JB_.mycr_GHaoPDQSPiXR-Qz8Ow5dcQJnKA-MTAOfXl5wOvv6e0RU119oU1yJYJSTQqOM9JF1NjE9jeeHa8TBFTH4CUEVKau.AKVZD9HePvEUvFl3kOBDWA
DKIM-Signature: a=rsa-sha256; bh=JJidtN2ZNDY+/n2UzjLtSeEjWg+P2BdhsCRb4SzYAoA=;
	c=relaxed/relaxed; d=t12smtp-sign004.email;
	h=from:date:message-id:to:subject:in-reply-to:cc:references:mime-version:from:to:cc:subject:date:message-id:in-reply-to:references:reply-to;
	q=dns/txt; s=titan1; t=1798297532; v=1;
	b=Lruv4yFjrmQpRTWlLRTB0OQUYeissCYQFx3E6S3Sb69yf/imOaSYPdBmVMQTavj8jeHBQRYh
	R2Gq8O3gfgTJS4rxmCpgXH/0DRYAeT82ruD6hycT3Z0Gv1Q2hLwd+FOIIyOmXU8s52kp11LIY6e
	fkVkl6+bUk0zZUObZp4AVtaU=
X-AuthUser: i@coly.li
Received: from smtpclient.apple (unknown [120.245.64.245])
	by smtp-out.flockmail.com (Postfix) with ESMTPA id 4jxQrp6hWjz6tlB;
	Sat, 26 Dec 2026 15:05:30 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] badblocks: assign rounded sector bounds in set, clear,
 and check
Feedback-ID: :i@coly.li:coly.li:flockmailId
From: Coly Li <i@coly.li>
In-Reply-To: <01cdb6c4-026c-45ad-a1af-ef882cf92167@kernel.dk>
Date: Sat, 26 Dec 2026 23:05:17 +0800
Cc: congnt264@gmail.com,
 colyli@kernel.org,
 linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <7448690A-DED8-4061-94D3-E0735066A2BE@coly.li>
References: <20261226134850.905415-1-congnt264@gmail.com>
 <01cdb6c4-026c-45ad-a1af-ef882cf92167@kernel.dk>
To: Jens Axboe <axboe@kernel.dk>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-F-Verdict: SPFVALID
X-Titan-Src-Out: 1798297532589937493.3659401.7786191206808933239@prod-use1-smtp-out1006
X-CMAE-Score: 0
X-CMAE-Analysis: v=2.4 cv=OpD2Iy/t c=1 sm=1 tr=0 ts=6b2fd7bc
 a=iJlhxMN6eGp5+sNnLm8e7g==:117 a=iJlhxMN6eGp5+sNnLm8e7g==:17
 a=IkcTkHD0fZMA:10 a=CEWIc4RMnpUA:10 a=asnCdhtuG_630ZbSzWgA:9
 a=QEXdDO2ut3YA:10

Hi Jens,

Don=E2=80=99t waste your time on this patch. The bug is real but the fix =
is improper. The fix from Ramesh Adhikari in Sept is better.

I will submit the series to you.

Best regards.

Coly Li

> 2026=E5=B9=B412=E6=9C=8826=E6=97=A5 23:01=EF=BC=8CJens Axboe =
<axboe@kernel.dk> =E5=86=99=E9=81=93=EF=BC=9A
>=20
> What follows below is an LLM review of the patch.
>=20
> Applied to axboe/block-7.5 (ed11d728cf3c). block/ builds clean.
> Verdict: has issues. The rounding itself is right, but with
> shift > 0 the table is still in the wrong unit for its readers.
>=20
> [PATCH 1/1] badblocks: assign rounded sector bounds in set, clear,
> and check
>=20
>> _badblocks_set(), _badblocks_clear(), and badblocks_check() call
>> rounddown() and roundup() as standalone statements without assigning
>> their return values, so sector alignment when bb->shift > 0 is a =
no-op.
>=20
> True, and the three Fixes: tags point at the right commits (all
> v6.7-rc1). But before that rewrite the code converted to blocks
> (s >>=3D bb->shift ...), it did not align sectors. The readers of the
> table still expect blocks: badblocks_show() prints
> BB_OFFSET << shift and BB_LEN << shift, md's super_1_sync() writes
> the entries to the bad block log unscaled, and super_1_load() shifts
> them up by sb->bblog_shift when it reads them back.
>=20
>> - rounddown(s, 1 << bb->shift);
>> - roundup(next, 1 << bb->shift);
>> + s =3D round_down(s, 1ULL << bb->shift);
>> + next =3D round_up(next, 1ULL << bb->shift);
>> sectors =3D next - s;
>=20
> The table now holds aligned sectors, and the readers shift them
> again. Reproduced with a test module (attach/bbtest.c, shift =3D 3,
> badblocks_set(bb, 1000, 4, 1)) in a VM, base against patched:
>=20
> base:     table offset=3D1000 len=3D4   show "8000 32"
> patched:  table offset=3D1000 len=3D8   show "8000 64"
>=20
> Full output is in results/bbtest-base.txt and
> results/bbtest-patched.txt. An md v1.x array would write 1000/8 to
> its log and load it back as sector 8000, 64 sectors. I did not run
> that through md itself (no mdadm here, RAID1 not in the config), so
> the md part is from reading super_1_sync()/super_1_load(): not
> reproduced.
>=20
> So the mismatch exists since v6.7 and the patch neither causes nor
> fixes it. It fixes the rounding only, and the commit message reads
> as if shift > 0 works afterwards. I'd ask for a v2 that makes set,
> clear, check, show and the md log agree on one unit.
>=20
>> + s =3D round_up(s, 1ULL << bb->shift);
>> + target =3D round_down(target, 1ULL << bb->shift);
>> + if (target <=3D s)
>> + return true;
>> sectors =3D target - s;
>=20
> The early return is needed and correct (without it target - s
> wraps). The effect for md with shift > 0 is a behaviour change: a
> set now marks the whole block, and a clear smaller than a block is
> a no-op that returns true (clear(1001, 2) in the test). That matches
> the comment in the code, but the commit message doesn't mention it
> and gives no sign of a test with shift > 0.
>=20
> The switch from rounddown()/roundup() to round_down()/round_up()
> with 1ULL is fine, the value is always a power of two.
>=20
> Only md can set shift > 0, from sb->bblog_shift of a superblock that
> already has MD_FEATURE_BAD_BLOCKS. null_blk and nvdimm always use 0.
> I couldn't check here which shift mdadm writes.
>=20
> Do you want this as is, as an improvement on its own, or a respin
> that settles the unit? I wrote patch-1.md for the second.
>=20
> Placement: block-7.5 is fine once it is right. It is an old bug
> (v6.7), reachable only with a nonzero md bblog_shift, so low
> severity and no hurry.
>=20
> --=20
> Jens Axboe
> <bbtest.c><bbtest-base.txt><bbtest-patched.txt>

