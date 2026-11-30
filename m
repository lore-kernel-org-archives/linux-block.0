Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031107;
	b=VzLQ1hn+h7Gv3qLf3fBZFcJXmpe1mUBPbMjw5EoYYS38WXDI7D4z4iZsSSbOX6YkIt4+
	 CWrnBXEWDd4MGWNexHxgqVETMXPBJW9v7ANbSBMWX72tVc83CDfPs3b2IJJq9NAt+lU/H
	 UYpTTVblLe32u/OTJ+3pZzRzf0D8utb/SBvXZlxlmRc9kS2IqynW98DWeWK21Yp1ezqvQ
	 0GXY5lOARGKPKpk/LE/F8WHBnVuYPmdVKZ169b/96VkGCTdFwv7NtoSFkc5DCqFqqzdSH
	 O+8LBCutGEOXzgxvNZaMIQJSdnZz0D9OHnv29WgVRagxn70oGWij+fdRp7VMEhP6OEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031107;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QiYZde59//5tSUe27C+8fJan4QZOIupNqm80bqKu0B4=;
	b=irqa4LVV7+WI5XcEy8VtX9t3LcNDXF06tFn9uf9mV+8JPoZRxUnkWZkRqz7GK0Oqnsv5
	 WBVGEp67Np/g0vXY4aDhkzrMpO+ELc4mtGU69rP4yuADKe/d2zGWxymDmxK1sPGlZ0vQw
	 9xGWAjjJJ9tgg0KXKFD4IHe+XwWhsFDVd3z5BTXCe+5zGxx818gNentq+vBSLBgl2Kwiq
	 5CdpTbBqO84sWU5hNMqzC+w8Fdw6ulexRR1gwQnHTaLTQbTrOMDLt2DcjCEj/fMtO8qRt
	 Jz8rn3Sd0DiiavRgxDXC/O2FPUSwdc4RgQqW4PN3d3N0xMnsUWfNVyFYdBuLQ8yo56A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goX0JtjF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F09606A6A7;
	Mon, 30 Nov 2026 09:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goX0JtjF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796031107;
	b=Y8Bmjw36SbfWkLR8kh9O8kzrOwR8vhRCRFM66QeF7ECquR1A0iDs2ikT50zZXBfVfzWP
	 Ac0DL6yWZ3Z3DaiKq2N7HAoSayLnMajUzA0gZv5Hd5Thm0F7lnVu+zxviJZReBB/2xrKb
	 C6jChP2Toe4k0gyfJqZjQ9/wKXAVPzCwnfEG4hv+0tI0SoNQCH2WbAbsEvePCLph5Qqlh
	 WA6KtWxo8JyjnbVwVcYKkcmiedpWEKOrIVXFuo/4K+vCZiw9EBx4A5qFxTDSMh8h1v5TV
	 Gyu7sg3Qr8BVdCCiq67HhNMvw/4/2LhIzWaGOC6kdNsyaJPS/J3zA3J1dVEHBxbsm5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031107;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QiYZde59//5tSUe27C+8fJan4QZOIupNqm80bqKu0B4=;
	b=nJOwwgcm+QDbNpjo5u2m38GQmEqm9HD80+jcoYjGuI49pkxIwzxMW78u343ka5FIy4MY
	 k+XKBUuSp5IW9AecJ/P80gJlxBQdolouVONWqbTYAuvOyTGLoXdpcZoNpyDhjaIuQGRsL
	 tlg8cz1Ocml7YMJonCXlaZr+50rszt+XCgmJWHuHTtCPMtHa+EhrZTt/YsSPdoFP+GYrN
	 mJ7zhboWIQuBCuXQDn8AMpRYROy2hr5U/a5KKs16aW/G44yLINiG8yTku0o+NZQqEAuqI
	 PIXdQ4oosm6JnKQsAVTWF3BUGwbqWS0VC4Rp0LfD5JIHfJfbnew2KBnDkwRntMBbT9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3072E1F000C1;
	Mon, 30 Nov 2026 09:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031107;
	bh=QiYZde59//5tSUe27C+8fJan4QZOIupNqm80bqKu0B4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=goX0JtjFnAvUlztNSLqgaZVW/yMPaZPnkzNTYScjEajK+ocmJd9CS9c2mwE7q8O8g
	 lPAlhz/zg3W11LhPGGPx+G4R7O+6WgXs/0tQEggbUi28C/wZiMxYEq5y8FXu4hGBHB
	 BztNQafTMTa+CqVH/iBBDHkbrGnEiMfyGXHaow127yVOut9WrR1EMHoUBJjt934yaC
	 4sF6c7/Y2U75o8OVkYrjyIxEsXY4ChAUmwGGm/ZrNEmcDrg07GS8P39UqAPVbk0kTm
	 HPtUcym1WohK6nLDfmEo/2XZb1/pVaWnogIh05PsDQULi1OBPKfPOpO5CfHkoPyHl3
	 87d24WPb8RsgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B68FC4E78B;
	Mon, 30 Nov 2026 09:31:36 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Subject: [PATCH RFC 0/2] block: rnull: Fix hole reads and discard coverage
Date: Mon, 30 Nov 2026 10:31:32 +0100
Message-Id: <20261130-fix-rnull-memory-backed-correctness-v1-0-ff16977610c0@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHRCDWsC/yWNwQ6CQAxEf8X0bBUQIXo18QO8Gg/dpcgqLKQFo
 iH8u4sc32TmzQTK4ljhvJlAeHTqWh8g3m7AVuSfjK4IDEmUZHF8iLB0HxQ/1DU23LTyRUP2zQX
 aVoRt71kVKS9OxzJLyeQMwdQJh9n/5Q636wUea6iDeYXN4l9qhpTRCHlbLVHDPWlHlvfr35jvU
 hSbwDz/AC2H6223AAAA
X-Change-ID: 20261130-fix-rnull-memory-backed-correctness-a7d95f64ab7e
To: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796031096; l=1685;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=0wp5IwMQ/j+fsbxxhkueqaxwbkC5wsRw4eEVXcfn+YA=;
 b=HPnBwkIye5/kiWaIerDyMmJE72x2k/oW/NV92xUVFPie+C8Us6M2EMW4b94y1B2JPNKVqxC75
 xj3q7J2wbi1ATWOMPJm0yEKfyFKk+wkS1VdjRKtMMAXIH4Nr/1hBW8W
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com

This RFC is based on Andreas Hindborg's rnull-v7.4-rc2 feature
branch at 9c0fceca4feed. It targets the memory-backed driver
under development in that branch.

A read that starts in an unwritten backing page can return zeroes
for data in the next page. Stop the zero fill at the backing-page
boundary and look up the next page.

A configfs device can retain its backing storage across a logical
block size change. Track uncached occupancy in 512-byte sectors so
partial discards preserve data outside the discarded range and free
each page when its last occupied sector is discarded. Correct the
sector stride in the cached discard path as well.

The x86-64 QEMU/KVM checks covered reads across backing-page
boundaries, partial discards across adjacent pages, and reclamation
after discards. The checks included changes between 512-byte and
4 KiB logical blocks in both directions and a cached discard with
an unchanged block size.

---
OpenAI Codex assisted with coding and testing.

---
Peder Bergan (2):
      block: rnull: stop zero-filling at the backing page boundary
      block: rnull: track uncached discard coverage by sector

 drivers/block/rnull/disk_storage.rs      | 36 +++++++++++++++++++++--------
 drivers/block/rnull/disk_storage/page.rs | 16 +++++++++++++
 drivers/block/rnull/rnull.rs             | 39 ++++++++++++++++++--------------
 drivers/block/rnull/util.rs              |  7 ------
 4 files changed, 64 insertions(+), 34 deletions(-)
---
base-commit: 9c0fceca4feed5f1056f55abe9c7c70731402776
change-id: 20261130-fix-rnull-memory-backed-correctness-a7d95f64ab7e

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>


