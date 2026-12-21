Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839331;
	b=qvXSDzncDLGAI9d/kNPRKQYKPCjXPrgwAXudGHwDZ8AEA6GZO6uIEEhsMtdemKWkuq/W
	 PwFvH0bquZ+SCltUGGMqNm17beel4x3VN+TsjtnwAJu1RBa5qpzs9elYU9le8eEgKGlyv
	 +HVuNj7gDtYAY0YGeIWjysthS+z+vThU2hpHPDAtbYstseimJZZld+zGJ/Mxgw4bar5Dn
	 Wl+Xw0sq/MOmTS9hue0VBMIucUNO/+veqz7EawMk4rUN1Kp+3y6GxMR6vXOvdkLS6+p0t
	 ChYX9Ngwj/Lr11A/DxdT2HeQKfuLsy0SxmLZzo4B1oDSyTg9YN4aFncF4CLGGE/htWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
	b=PcEDA7iDeu2JPCP2LKZNBTaDIFIiNNFdQUqizBVLeJ7ocx01woOgrC31/9yD3EqPjQs2
	 yftgMm4HTqY9TdAECuxgdyXmODJdU28wMd0pN3UNxNcyr8rjzdahRl6Fa4+dSYowJX4KT
	 4C705QVWkjLLLnl2Wb3FOR0xD3B9wczQmzlW5z7nchH2FOtN0y/YMat/ysGa8iGFxiPG1
	 +3aqrRbYRGjrgzvRXYlFGT1zLjCXn/ok6gZkVoq9kYWuOjFE3gynukHuSk0af/keNqJna
	 cTKyyzCMG01IglX15dxWtWy6FFUA2k8gEM74x8MdmAA8NmXJpotu9ON6GOKZzhce9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwJKArVM;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC35606A6A3
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 07:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC35606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwJKArVM
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so2686781b3a.3
        for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 23:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839330; x=1798444130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
        b=dwJKArVMEAyPc9+ExKcHOVBllPKaenInYxlkCgShF5GXoCvXS8IGNr5VuBrqViLTfP
         nj2z9i4AlWFt1mONWz68vaJCuDMxPxc7mQsQ5eIHRgGAKdtnVEMsGLhnL/R+WdCW264e
         ShXt5023g/uiRh8bhn4Zejvrq4qUoQPBvsQiBG1NPRaBQMF9cp4y10VNVJzuqBCTK7Kp
         zs7cNIKlGPaNvRaw4kVL//BypkcZk1c2OjkDC8XPB1kUrFgMhpmct8S6P2Igr1ZzI4wy
         gmrOJOr0hJH46ouFenOVBZTHqGNO4VqIJnKjh4gFpxNr2Y7hwfkU9QReFX4GSDIFiSkw
         ictw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839330; x=1798444130;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MvkV81C1szPxsyv/vpFPMhkHBOPGo3wZuPYaRHjqGqk=;
        b=QqomtzWC9W3d/NNWiNDoVLCcQbArJpFgYLZLnwOENv1Ek4rVbEp9D7EMpDg9ZZ4Wp2
         tZ4HOhCjmSTv6HFJT2v62oIxbGZ1nEIQEVJY9PE/8cjd3NKg7yG9hNrPPDIg7wIW02lP
         UAp8KARBEFfU7FmmXpXomG5HLwCDIinP1n2xiX6aYIRGzZxcIkZ9wHp5Xzf4sVMCX63c
         QlRnMoEFI+C56VHx88RC2kY6wRmhZaDZnhvKJ5kjaoOktBM6gQIJnusDMcJr0JdZOoEA
         uc1gLvDhCdUTrdjv1n498O2m3rejpXQUlTyivhPcBxwKE/DoGSgsE8FJs1XOBNH3e/OK
         beXA==
X-Forwarded-Encrypted: i=1; AL+hErFns4iyt/Du+P4nl/bhUL8PIFH+orTD/F1fmeoWKvq16hTl1ror5dObmlholPvwDeCQD+Cgd7syIPYakQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdx6uPBYpeCor4b524GV+t3gJILx806AcNWz4+0vB8xJS3Sxh0
	Vtl5fz+8wjKG0W/NU/Gyr4GXXEHo+7YmSWIv7wTl0lA/pNgWQGaKCY2C
X-Gm-Gg: AZFdTZeXUmYC2W9K8EwwrN77DVYv1mE02+scmI0CTRyxxckKfzgJ9gQAn0Wml+ObaFi
	m71a8i9/oewWkvtSKCOaeDCBuejUypj3C0XY4iZB3hli+0mrUXyMvwsA6jaie1VoS3H5Z3Dev36
	lnGFGytZulxqd/0DM749ZbogYaeI01J/7/dv6vEE8HCF5CBK4L4DdMIFj79amCyKsBiW6sKiD/u
	MYzA40bbBlVme0RWlG0GWjjQ+42zEXq+gfFqyLNbQTagcWCMMQxywWxQH8Vl0jfHitR1fx7pCdo
	4V9cbzZV8MU3Hc7Y4RP9tgJpQX3JpWVgSUGbcQZMaO5jcf+bleKe2n5St0otjqa73MsnOPSw2mE
	wjRRfBwE/lqjJAkzVHMUjYh2+8iWSL+qukF3iCpsjg5E1Eo8Q3oc5M2kJHH0YNdyrxZHzA+Cuaw
	6OZO6/Cpcy6Ir6Yn2mO4Sf54TUkKsZAC1eKa2robm9WV2Us/WkjgZfi81UaMaRaWwyCpiKAzdBm
	GXjnd1VMJaamFfQkxQVr9LFKaqaENdgW3x6Nwj4sMtQqx9KwUpw75N3bcJDCbun5yXFYgPlZQ1z
	4VULJagoOKydF164SISMcmzkyd6EqFECRiH/l9jDr7VddhCosAxQTb+mgt8vnMSUbJFC0CL95Mn
	3D0rG+WpFmFDvrFMWQ2U5DrTA8P1opNsrB/ncI2/lcddDWl+tMyI9Xoh9CQbTJYRrh9WJ
X-Received: by 2002:a05:6a00:b96:b0:8d8:35fe:f54 with SMTP id d2e1a72fcca58-8f246da6abcmr4795225b3a.32.1797839329790;
        Sun, 20 Dec 2026 23:48:49 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm4834615b3a.44.2026.12.20.23.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:48:49 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Asahi Lina <lina+kernel@asahilina.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Zhi Wang <zhiw@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Carlos Llamas <cmllamas@google.com>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] rnull: reject device size overflow
Date: Mon, 21 Dec 2026 15:47:55 +0800
Message-ID: <20261219-rnull-overflow-v4-v4-0-da6a7fdf7897@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261219-rnull-overflow-v4-554849d418bc
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

Expose the existing block-device capacity limit and use it to reject
rnull configfs sizes that would wrap during MiB conversion or be clamped
by set_capacity().

Patch 1 moves BLK_DEV_MAX_SECTORS from the private block header to
include/linux/blkdev.h. This makes the existing macro public without
changing its value or C users. Patch 2 uses it in the Rust block
abstraction and validates rnull sizes.

The series applies to v7.4-rc5. Both intermediate commits were built on
x86_64 with LLVM=1 and CLIPPY=1 for rust/kernel.o,
drivers/block/rnull/rnull.o and block/genhd.o. Source-derived host tests
exercise the store and constructor conversion boundaries, including
rejected inputs leaving the saved configfs size unchanged. The final
exported patch emails pass git am --whitespace=error on a clean base.

Changes in v4:
- Split the public-header macro move into a separate prerequisite patch
  and explain the API visibility change (Andreas).
- Rename the Rust capacity constant to DEV_MAX_SECTORS and document its
  device-capacity units and set_capacity() clamping (Andreas).
- Describe the constructor check as defensive validation for future
  callers that bypass the configfs store (Andreas).
- Refer to SECTOR_SIZE in the sectors-per-MiB documentation (Andreas).
- Add a stable backport request to the rnull fix and identify its
  prerequisite below the cut.

v3: https://lore.kernel.org/all/20261204145156.2564382-1-poilandgginchi@gmail.com/

Changes in v3:
- Move MAX_CAPACITY_MIB to configfs.rs and make it private (Andreas).
- Include the maintainers listed in the v2 review in the recipients.

v2: https://lore.kernel.org/all/20261204094213.2149164-1-poilandgginchi@gmail.com/

Changes in v2:
- Move shared capacity and conversion constants to the block abstraction.
- Reuse the C capacity macro through a public header and bindings.

v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gmail.com/

Link: https://lore.kernel.org/all/179758821666.3884985.13618926476705991402.b4-review@b4/

---
Shengqiang Zeng (2):
      block: move BLK_DEV_MAX_SECTORS to blkdev.h
      rnull: reject device size overflow

 block/blk.h                     |  1 -
 drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
 drivers/block/rnull/rnull.rs    | 10 +++++++++-
 include/linux/blkdev.h          |  2 ++
 rust/bindings/bindings_helper.h |  1 +
 rust/kernel/block.rs            |  8 ++++++++
 6 files changed, 38 insertions(+), 5 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261219-rnull-overflow-v4-554849d418bc

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

