Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663226;
	b=fkQ+qdhFDWhvnHZVxNc8JBzty3Rl501elztoyQ0T5VzfTusfL9tzyzvhZGERz7vFpc5k
	 oD7m+/CiM+6jzWiuneVrhCndSNHIbowBTnAxHW+0C1CiDYXFah4PwC1W35yFd9/RFsFLz
	 FfI3QxqutHHOFuuz4jDMYCLM7kuhR0qlXTt/Ud7XAOfdL3jyWw2IIQnMrfMIcS40ZclVJ
	 AFcIFhsfQi4+0WSKMP7SWBBgXonsa1EPEexXPSyk3vZfR5JdPx+uDEiCEuZZMKH9LZi1V
	 HRb8m7YT3BU2X5DlLiCTC7eYFdngOBj2Zc9e+i6eD5k4oD6kV15Xbo3juNvj1wmrqGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
	b=OnziTZMtA362+Rn99ovmmq7Nwe6IM9ZRgrPk9CuN95S9CCdZ15p5gL4u4O5e/9z7NBoC
	 6ATPt1LrY0t6Tf/8yzDlhjgfJgUmUITr+9O1oMFCh1ynfyd2hLYLmzzb7dK/+ayE9mciv
	 lsh7Wb34pFXQv+6NMX0xzKZ04IfHHnjFK+JEb8A5fFj2a73HScmdaevHcbSlCkuFv3znU
	 T9gaROD9hQKYrcHFlZ9UnpDKH6WkQENwpsiktcz22rl98IR3G+8k6RW53RWXMu1VYXRBh
	 /yMF1AW5uHoScJEQWpvZnZkmVoU2qU2tlmnGIILUcDwA81pnyBEaOae87fBLvwTgD+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="BFfNPz/U";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B6A606A322
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 17:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B6A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BFfNPz/U
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso48945eec.1
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 09:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796663224; x=1797268024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
        b=BFfNPz/UQIif3yK+KQTV3NO8lEdxVprfe1vGimZF0RueEmv2IalMmgGni/cQ5g51OH
         utQ75Fc/UKdF/EY1IlF4/PHNYgzc9SU0sQN3BgU8gdHnwJIqLRIiODIW4g4JT6ma9xW5
         S3J7B58YckPaSlU2wALgLH1W/jGel8jeAR165iZ4C9N6IpYVm8D2Ec0RXkInsSvbN8ZK
         fDORf/H6pxkr7mzsSq9wiD9+XiESAoizJPWagK2lSahqzjqX1bBb75FZGpndzITPDL/D
         YZQu2QJhrLEX1/yVyUgZxuHRDMEV65RkjotFvLtqBMusW4yGWXLMrgMkaV4VDtVtEap2
         yelA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663224; x=1797268024;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
        b=TiUfz3AKN0jppyewh3s0Cn2Z+91wT91MoqI0FiOsvy85i5n+9z7iDgllDKXljTe+Ma
         5oKdKKQH5vzF/9oVRyeAsIL/KE0WVaPhvY5JbJ4vgdFA7HI8SkvF53JYRkJnced4WmjI
         67XgAl7C/NwQug3A+lujr/iqSts+dhjDG6qM4AtNFBPLwpYXuvJO56fDf6GXHZVWOltV
         hUEk91qyUgw/WO97RqToD0Dxbk3qfNZXITuptbVHmKSCd7Lh8CAoew4HsoFyyxeZMt71
         VDBmpGRKckL9+ZHAltXixHPqSFQy1KzweiwmnsePWVqpHyGh1rjWMNGm5n/dfEOObgxA
         JD7Q==
X-Forwarded-Encrypted: i=1; AL+hErENiO63mIRbxI9R4hxv4Q642kLo4zRq5DMuqcET0EoMU8mjQsNbnlCoBKEFce+g81UYmfxZ8GY0DBFe3w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhpl4lTlMMCx9mSAFmXzNHjw3KG6e9ABCIYMtUp8FYYS6z3shF
	NL4IgMd/2iK4u72CIFesf2F1YrMZ+x/6MGa69yGJjcfwPYXH4UqO1vEYE6P1lpi6oSc=
X-Gm-Gg: AZFdTZd2WOLJH2UTW3DTShOVsxbMD+U5NcpsNkJUoN6HtZlKJ5LM9gKfNxAjxcu/KME
	vU/jrM7t1U2VUS7TDSe4wEO1xDVjbOH4TPFt0bYAMcWro5WC29QZfQR/oxUJrNfAFCJek7hbjcp
	X1AwlvYfqyfrDTG/g3iDNEvdQzxkb9o6WE5sAawArustirbFgHuODgCjcXrtCeXGjhjhBT23en1
	KOFI1JBPd21zu3PhPSptKTNa8lVAfGzI6NeHz3a4svqHw2xeJMopg6XXtGMCkoxqYQupGMsm2wv
	B8hPBVgBW5Pjc/6KoegvN/l3s1wCuQ0HrNf8u7jWMtrFZ25ONxg8LT9wz1GW83P8gNjlCsMEBi4
	lKkS5NfvFtIoH50c0jw5FbZ6IwxZuIA2xww11WJSkAap5hRp/dQZVTq55oqkjmCNKEQ9i00GzUg
	Z4tmvD9G4JZWyF0+JpOqgae3XsEH6zkzh9lrEb9bdVaGYNMfvKLzw2T42r3p+e8pVCWAe8+wT7T
	uSj74x+p7MX6g4ujagWPJjWaRCyd1idjhbwdOVjbC++Z9cLXa74XNBK3IBvH4RsF2tgziSixL41
	Yj8tGH/46bPf5Q0gTJgpOATWNn5KJlG3GW8ASgwReclDKLDVJ/qeGM1woGQBGtZg9fL7QQ1vqwS
	K+l/4HOD3mAu40GnvGTsVvV9z2/3PDWser1ro0TiOCx5Xb9th
X-Received: by 2002:a05:693c:220a:10b0:386:bd8:7abb with SMTP id 5a478bee46e88-389abf1c684mr71733eec.11.1796663224201;
        Mon, 07 Dec 2026 09:07:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43660754eec.12.2026.12.07.09.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:07:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
 kernel-tls-handshake@lists.linux.dev, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 Donald Hunter <donald.hunter@gmail.com>
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-Id: <179666322281.13885.3137418719651229732.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:07:02 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
> As discussed in [0], this is the DRBD 9 rework series, for
> for-7.x/drbd and linux-next, and later the block tree.
> 
> The in-tree driver is DRBD 8.4. Development has continued out of tree
> as DRBD 9 [1] for more than ten years, and the two have diverged a long
> way. This series brings the in-tree driver up to DRBD 9: multi-peer
> replication, a transport abstraction with a TCP transport, the new
> state machine and meta-data format, and an optional DRBD 8.4
> compatibility layer. The patches are grouped by topic. Some of them are
> large, because they replace most of a file.
> 
> [...]

Applied, thanks!

[01/21] drbd: mark as BROKEN during DRBD 9 rework
        commit: 5b6194036b4e9459eeecfe21137ff251ce3c7bbf
[02/21] drbd: extend wire protocol definitions for DRBD 9
        commit: 4b86158126635d9e3725329ddc46d57ccd0c9c77
[03/21] drbd: introduce DRBD 9 on-disk metadata format
        commit: 8f0ae37b13b07f5767236dd2182bcc98396bc1db
[04/21] drbd: add transport layer abstraction
        commit: 0139097a98379a060163d3a27ff3f850cc7b41ac
[05/21] drbd: add TCP transport implementation
        commit: bac1fe2627f9ecd33556ff0622594029361fe7f6
[06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
        commit: 34a8aa47247a2283bc3b7a4ae5ece0b9c7fd3ffc
[07/21] drbd: add DAX/PMEM support for metadata access
        commit: e83a94a7252c96ef7e8145462b09b9fe41eb1274
[08/21] drbd: add optional compatibility layer for DRBD 8.4
        commit: 882fe6a23262085a4e65a41762c68684f14d6ef8
[09/21] drbd: add application/resync IO synchronization documentation
        commit: ff40bfa1ebc98661b115b5dd72f22be8c3f66818
[10/21] drbd: rework sender for DRBD 9 multi-peer
        commit: 7ed52b81a2205c5649ef528ed3cb03b42d351182
[11/21] drbd: replace per-device state model with multi-peer data structures
        commit: 3bd4578c151f4d8d2cb03192b5923f5c8d6bc565
[12/21] drbd: rewrite state machine for DRBD 9 multi-peer clusters
        commit: da45a90e19e1569dee9d7ae43b559d0695922bb2
[13/21] drbd: rework activity log and bitmap for multi-peer replication
        commit: c84a736fd1c02c80e83d54e1072162898681d43d
[14/21] drbd: rework request processing for DRBD 9 multi-peer IO
        commit: 222d51c74a1df0e3c767705dca0846b5dda07a10
[15/21] drbd: rework module core for DRBD 9 transport and multi-peer
        commit: 3bc02ff5d2cc7f8d0bc0c6690a6b28a18372fbf1
[16/21] drbd: rework receiver for DRBD 9 transport and multi-peer protocol
        commit: 7fa9349f172b510a16cbb472ab1b85750eef94f4
[17/21] drbd: rework the netlink core for DRBD 9
        commit: 5861e91284b4e28cba572707ceb132fca7cf18be
[18/21] drbd: serve the "drbd" genl family at version 1 for existing userspace
        commit: 5f17ae095c63a3dcb3e5572ea9f7e9f6c3c2e24e
[19/21] drbd: add the "drbd2" genl family
        commit: db6f079164c8ac5179267ef5e864a5be14fb8eb1
[20/21] drbd: update monitoring interfaces for multi-peer topology
        commit: f39093771cec27f9e0bfd9e258a7ac86f586c4ed
[21/21] drbd: remove BROKEN for DRBD
        commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a

Best regards,
-- 
Jens Axboe



