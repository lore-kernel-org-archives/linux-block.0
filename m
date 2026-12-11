Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002145;
	b=Efr4bAwnRgURrq9uZHk1Em2kc/LFamBcC/puZS9tGKCbWTxir9gQtI/TtpnutXgI+z7X
	 W6hWQmL1J9zk5LCbEcSM6JY+Cc68EFr1ZM29zeQL8AYqM2Z437ZbhLrAI1+kvYeH7hUjz
	 MCUR3QjyTpy1ShN6abDVW0IP9d8t1zCkaBDEEC+1qGUfsEpy0AgrvuwyraHXenzNSsb8M
	 vponbMO1Z62RPSvmxu2FNFeg6rtCDPgcb5cS/J76PWRLvHhIrzZG2SXg2lh0R1h77uTOW
	 f0Z+UX/O872LuUHLHeVmfJIS93RerDKUmQ+MMXInbvcvKcREdg2KAUmJWENsenpo1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002145;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NhUxQsix2PBDwShZkQZ3o4NNmMSz1krQJ7M923gMgO4=;
	b=ldy33fHHZ/jlyzAr8r6+cHmXH8EHCwgvpHef7ys824BcJQHED4U/VxDzHtDFvJ5O1Cib
	 ARRoElZEkCKpfiUfh7PVe+iOwOW9UqH3m+dB3FLH/Xd1j/fh0O2a2xTM8msnvGmmWRzaN
	 Ik2zbs7hNj6yB/DhF1GlW7LSX1bN1sobv79JSG53RH3OLkKHsP9ksgQeX99Qd2hI9DI5o
	 uHrj56zb/QSvN9AiPbFAlofltyvzQJ2eznzYSfFJVIifK7aLVcfWpRxpJkk0V85n5ea6q
	 oP7JMyh8QajE+s6Zqa9irUS8wjHGHq7yNDGVC/JAUoARR6HVgGuTRk/HE8dIfcKKkXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cao+kFVx;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8576606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 15:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8576606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=cao+kFVx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797002131; x=1797261331;
	bh=NhUxQsix2PBDwShZkQZ3o4NNmMSz1krQJ7M923gMgO4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=cao+kFVxD+/Yj+EZxT1k6mrPAg4VTM9ELCYiIDmsfbOmSAgXi5TA+Djo0J5wUHHfN
	 lR1bNLSUS41fZdzs+lGvf509BK3kV9JKdsMIMk6ug3EYDTSI2peI9fvaQhRlXF0chu
	 BRRd0x6/zBGEMEVxE7eX1Sq8B06mt6+jGtp5+PP2WBw95zglsmDI9BWGrPvj1UcJV+
	 OnJrISktQzxQ+OwTNrCEJtVKI5qayPV8hI8KqXDDByahrKUW7k1MQgl3zx46p9XMal
	 EHP4XDZsmYGPysd/yZx6xcOT0alcbdc46X3DWJ1Rh8iO2g4V/9lvvZT4fgpZTHnNsL
	 lloDZ7j54ULXQ==
Date: Fri, 11 Dec 2026 15:15:25 +0000
To: "axboe@kernel.dk" <axboe@kernel.dk>
From: contectforbusiness@proton.me
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH 1/2] sbitmap: fix batch allocation skipping last-bit-free word
Message-ID: <RX5VRjFQZGaX5pnCb-T-AaXRs0hut5gIw2CV_vV0xOltEpCf4C9wcpgw9dwolIRyJ5Rt5cQwQkXXieNhoA9oVXKId_0feMhK0p2mMLWQ6jg=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 7e83d1ce455230c5e0a87bc8c8310751f0c674e8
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

    __sbitmap_queue_get_batch() skips a word when
    val =3D=3D (1UL << (map_depth - 1)) - 1, i.e. when every bit except the
    last is set. That is wrong for nr_tags =3D=3D 1: the last free bit shou=
ld
    be allocated (mask 1 at offset map_depth - 1, after the existing
    >> nr normalisation). An empty depth=3D1 bitmap therefore always
    returns 0, and a bitmap whose words are all in that state does too.
    Delete the skip entirely; find_first_zero_bit() plus the existing
    nr + nr_tags <=3D map_depth test already reject words that cannot
    satisfy the request, so semantics for nr_tags > 1 are unchanged.
   =20
    The same function computes ((1UL << nr_tags) - 1) << nr, which is
    undefined behaviour when nr_tags =3D=3D BITS_PER_LONG (reachable when
    nr =3D=3D 0 in a full-width empty word) and for nr_tags <=3D 0. Guard
    1 <=3D nr_tags <=3D BITS_PER_LONG up front (returning 0 otherwise, whic=
h
    matches the previous outcome for nr_tags > BITS_PER_LONG since no
    single word can hold such a run) and build the mask as
    (~0UL >> (BITS_PER_LONG - nr_tags)) << nr, whose shift is always
    in range; nr_tags =3D=3D BITS_PER_LONG then correctly yields ~0UL.
   =20
    __map_depth_with_shallow() distributes a whole-bitmap shallow_depth
    over the words, but its per-word remainder test
    (reminder >=3D (index + 1) * word_depth) loses one bit for many uneven
    geometries: e.g. depth=3D7, shift=3D2, shallow=3D4 gives allowances
    [2, 1] instead of summing to 4, and depth=3D100, shift=3D6,
    shallow=3D10 gives [6, 3] instead of summing to 10. Replace it with
    differences of floor(cumulative_bits * shallow_depth / depth) at
    the word boundaries, which telescope to exactly shallow_depth for
    every geometry. Only the distribution of remainder bits changes;
    the whole-bitmap total documented since commit 42e6c6ce03fd becomes
    exact.
   =20
    In-tree impact today is limited because blk-mq falls back to the
    single-tag path when batch allocation returns 0, and affected
    elevators are at most one request stricter than configured. The
    API contracts themselves are nevertheless violated, and a direct
    caller has no such fallback.
   =20
    Testing: new KUnit suite in [PATCH 2/2]: test-only kernel reports
    '# sbitmap: pass:2 fail:5 total:7'; with this fix
    '# sbitmap: pass:7 fail:0 total:7' (QEMU run
    https://github.com/thisisforlearn/kproof/actions/runs/48776777043).
    checkpatch --strict: 0 errors.
   =20
    Fixes: 9672b0d43782 ("sbitmap: add __sbitmap_queue_get_batch()")
    Fixes: 42e6c6ce03fd ("lib/sbitmap: convert shallow_depth from one word =
to the whole sbitmap")
    Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
    ---
   =20
    diff --git a/lib/sbitmap.c b/lib/sbitmap.c
    index 4d188d0..2e647b1 100644
    --- a/lib/sbitmap.c
    +++ b/lib/sbitmap.c
    @@ -212,20 +212,27 @@ static unsigned int __map_depth_with_shallow(cons=
t struct sbitmap *sb,
    =09=09=09=09=09 =C2=A0 =C2=A0 int index,
    =09=09=09=09=09 =C2=A0 =C2=A0 unsigned int shallow_depth)
    =C2=A0{
    -=09u64 shallow_word_depth;
    -=09unsigned int word_depth, reminder;
    +=09unsigned int word_depth;
    +=09u64 start, end;
    =C2=A0
    =C2=A0=09word_depth =3D __map_depth(sb, index);
    =C2=A0=09if (shallow_depth >=3D sb->depth)
    =C2=A0=09=09return word_depth;
    =C2=A0
    -=09shallow_word_depth =3D word_depth * shallow_depth;
    -=09reminder =3D do_div(shallow_word_depth, sb->depth);
    -
    -=09if (reminder >=3D (index + 1) * word_depth)
    -=09=09shallow_word_depth++;
    +=09/*
    +=09 * The allowance for this word is the difference between the
    +=09 * cumulative proportional boundaries at the end and the start
    +=09 * of the word, so the per-word allowances telescope to exactly
    +=09 * shallow_depth over the whole bitmap.
    +=09 */
    +=09start =3D (u64)index << sb->shift;
    +=09end =3D start + word_depth;
    +=09end *=3D shallow_depth;
    +=09do_div(end, sb->depth);
    +=09start *=3D shallow_depth;
    +=09do_div(start, sb->depth);
    =C2=A0
    -=09return (unsigned int)shallow_word_depth;
    +=09return end - start;
    =C2=A0}
    =C2=A0
    =C2=A0static int sbitmap_find_bit(struct sbitmap *sb,
    @@ -522,6 +529,8 @@ unsigned long __sbitmap_queue_get_batch(struct sbit=
map_queue *sbq, int nr_tags,
    =C2=A0
    =C2=A0=09if (unlikely(sb->round_robin))
    =C2=A0=09=09return 0;
    +=09if (nr_tags <=3D 0 || nr_tags > BITS_PER_LONG)
    +=09=09return 0;
    =C2=A0
    =C2=A0=09depth =3D READ_ONCE(sb->depth);
    =C2=A0=09hint =3D update_alloc_hint_before_get(sb, depth);
    @@ -536,14 +545,12 @@ unsigned long __sbitmap_queue_get_batch(struct sb=
itmap_queue *sbq, int nr_tags,
    =C2=A0
    =C2=A0=09=09sbitmap_deferred_clear(map, 0, 0, 0);
    =C2=A0=09=09val =3D READ_ONCE(map->word);
    -=09=09if (val =3D=3D (1UL << (map_depth - 1)) - 1)
    -=09=09=09goto next;
    =C2=A0
    =C2=A0=09=09nr =3D find_first_zero_bit(&val, map_depth);
    =C2=A0=09=09if (nr + nr_tags <=3D map_depth) {
    =C2=A0=09=09=09atomic_long_t *ptr =3D (atomic_long_t *) &map->word;
    =C2=A0
    -=09=09=09get_mask =3D ((1UL << nr_tags) - 1) << nr;
    +=09=09=09get_mask =3D (~0UL >> (BITS_PER_LONG - nr_tags)) << nr;
    =C2=A0=09=09=09while (!atomic_long_try_cmpxchg(ptr, &val,
    =C2=A0=09=09=09=09=09=09=09 =C2=A0get_mask | val))
    =C2=A0=09=09=09=09;
    @@ -555,7 +562,6 @@ unsigned long __sbitmap_queue_get_batch(struct sbit=
map_queue *sbq, int nr_tags,
    =C2=A0=09=09=09=09return get_mask;
    =C2=A0=09=09=09}
    =C2=A0=09=09}
    -next:
    =C2=A0=09=09/* Jump to next index. */
    =C2=A0=09=09if (++index >=3D sb->map_nr)
    =C2=A0=09=09=09index =3D 0;
