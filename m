Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588191;
	b=Ta3gecsCGzv6dSQVVzRtsyo1V3w+s67r59NwZT6XXzS9M66ryIFclj8P8MiETSsECrV3
	 TvZkbwUIWXTnj2jKoNa4X3GRY9cLPLrEhMRx74gx3XcM22MAtbw/xFYL6HnOWhK/4CoYE
	 VoGsi9b2pkAIuAAY0dy+ijJhCO5sDC4uDyvj1aenP7FcVlMp1LMgaDERsD+0vHcQB94r+
	 GMsZD52FXRDzRCsF4NTJ0XUfgCVCjXQOfMRtngD+lBhy1KMoAtRqhNLjazunjqGR6OOQO
	 8YHQyQXj4hEBzmHV+xyycEbvK1NCVIItzzeIHsu0Q4r6Y1ik6eTa2xXXjdr0xhsHxgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588191;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GNMuqCj+//RBf2cWDrBF93u7bdGirMSB/DVU6GLLrEc=;
	b=JmFdJJYuhUsEtZPsOT5LMIKftz7TkLfVewV5QJDXd6/ax2VUXK0tmM4Raf0cJnODQ7g1
	 iTboyWzcJIVTsL9AaFKBHSQ/MPYx3qEQ4yx1qj/Z90G9u4lyTbSbhcZEvNedb1e6RJmt5
	 YP3plbvOKEvn+ag2wnV+h1PcdOWnUkfXLDG+uslqJbf0qorecUQvIUWMWBWtqdpjnsudT
	 dtMoCVKHREMVzfwy6RwxnK8gjPLs/b5ix2mo5Ym+8ER8fE738BFYKFy/VApHpCbnCgKUq
	 0FvTlmY8g1XeRfil5ezm318r0ekypBQ8zjJrLB6rVJ9T/u37zk8ee2yo84GqNgOXBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HP6o9NSW;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA31606A31F;
	Tue, 29 Dec 2026 23:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA31606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=HP6o9NSW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798588188; x=1798847388;
	bh=GNMuqCj+//RBf2cWDrBF93u7bdGirMSB/DVU6GLLrEc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=HP6o9NSWx0OD02C4lDDnIjNx4ItR0r8GPz54iDYnkPqdjRfRTTh6C3xs8l2WZclNU
	 Xb8bZzdW3qxo/w7qvBJfOog9L82W/7aGflOWmxpn5LnVg20/AvfS5LIgFe1TxKKSIb
	 inzYG/Ox+s+c8LmGH+tnebTO0A/4CdNgOfafYVqbu1iAwUCP701jrtKQzFFAi/H6RT
	 774d18sdVNcKV23BmmRl+/m/rySKVoCOsL/lkGuNpxZZu/DpdVXZCjP2TVM1RnFGp+
	 bcvEpOi/Xct1NWCClc56xRTljluNRfGPBFi4eHW1YD8ddpup/7Jfz9cmV5a6mIjUA+
	 j0QXwhGtOXeEQ==
Date: Tue, 29 Dec 2026 23:49:43 +0000
To: "axboe@kernel.dk" <axboe@kernel.dk>
From: NiBi <nibi8z@proton.me>
Cc: "phdm@macqel.be" <phdm@macqel.be>, "mfo@canonical.com" <mfo@canonical.com>, "objecting@objecting.org" <objecting@objecting.org>, "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] block/aix: bound %s reads of on-disk lvname.name fields
Message-ID: <cY_d09jiAMqYdV_coGDeeOQLepKwzaSiVmNCLwQqVimpCq9Eqys6X7rLBgS4asNzEFlT_USPwrZvFf75g7ysTSmVYLuNYolnDlm7IvpwtyQ=@proton.me>
Feedback-ID: 241974918:user:proton
X-Pm-Message-ID: 0a90eee8466fa525e98432f1dad6c7014a4d0652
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

The AIX LVM partition parser reads an array of 256 logical-volume
name records (struct lvname, 64 bytes each) directly from disk via
alloc_lvn(), with no guarantee that any entry is NUL-terminated --
the on-disk format reserves no terminator byte for this field.

Two call sites format an individual entry with a bare "%s" (no
precision):

  - seq_buf_printf(&state->pp_buf, " <%s>\n", n[lv_ix].name);
  - snprintf(tmp, sizeof(tmp), "%s", n[i].name);

In lib/vsprintf.c, string_nocheck() scans the source for a NUL byte
regardless of the destination buffer's remaining space -- only the
*write* is bounded by the destination, not the *read*. If the last
lvname slot (index 255, which sits flush against the end of the
16384-byte kmalloc allocation) contains no NUL within its 64 bytes,
both call sites walk past the end of the allocation looking for one.

Note that commit d43fdae7bac2 ("partitions/aix: append null character
to print data from disk") already attempted to fix this exact problem
for the snprintf() site, but copying through an intermediate
NUL-sized buffer does not help: the unbounded read still happens
during the copy itself, before truncation. The seq_buf_printf() site
lost its own (equally ineffective, but present) protection entirely
when converted from the original snprintf()+strlcat() pattern.

Fix both sites by giving the %s conversion an explicit precision of
sizeof(name), which actually bounds the number of bytes
string_nocheck() will read from the source, instead of relying on
the destination size.

Fixes: d43fdae7bac2 ("partitions/aix: append null character to print data f=
rom disk")
Fixes: c2d466b9fe19 ("block: partitions: Replace pp_buf with struct seq_buf=
")
Signed-off-by: Nicolas BINAND <nibi8z@proton.me>
---
Reproduced under CONFIG_KASAN=3Dy: a crafted AIX-labelled image with a
non-NUL-terminated name at logical-volume slot 255, attached via
losetup/LOOP_CONFIGURE, makes the kernel read past the kmalloc-16384
allocation into an adjacent freed page, reported by KASAN as a
use-after-free in string(). The same crafted image no longer
triggers any KASAN report after applying this fix.

 block/partitions/aix.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/block/partitions/aix.c b/block/partitions/aix.c
index b01b2c62162d..159f98129e79 100644
--- a/block/partitions/aix.c
+++ b/block/partitions/aix.c
@@ -272,7 +272,8 @@ int aix_partition(struct parsed_partitions *state)
 =09=09=09=09put_partition(state, lv_ix + 1,
 =09=09=09=09  (i + 1 - lp_ix) * pp_blocks_size + psn_part1,
 =09=09=09=09  lvip[lv_ix].pps_per_lv * pp_blocks_size);
-=09=09=09=09seq_buf_printf(&state->pp_buf, " <%s>\n",
+=09=09=09=09seq_buf_printf(&state->pp_buf, " <%.*s>\n",
+=09=09=09=09=09       (int)sizeof(n[lv_ix].name),
 =09=09=09=09=09       n[lv_ix].name);
 =09=09=09=09lvip[lv_ix].lv_is_contiguous =3D 1;
 =09=09=09=09ret =3D 1;
@@ -284,7 +285,8 @@ int aix_partition(struct parsed_partitions *state)
 =09=09=09if (lvip[i].pps_found && !lvip[i].lv_is_contiguous) {
 =09=09=09=09char tmp[sizeof(n[i].name) + 1]; // null char
=20
-=09=09=09=09snprintf(tmp, sizeof(tmp), "%s", n[i].name);
+=09=09=09=09snprintf(tmp, sizeof(tmp), "%.*s",
+=09=09=09=09=09 (int)sizeof(n[i].name), n[i].name);
 =09=09=09=09pr_warn("partition %s (%u pp's found) is "
 =09=09=09=09=09"not contiguous\n",
 =09=09=09=09=09tmp, lvip[i].pps_found);
--=20
2.56.1

