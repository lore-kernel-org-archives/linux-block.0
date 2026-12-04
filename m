Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392591;
	b=bpa+eDG2nxs1vm2B+LzlIGpAudk77xyOa6POb1zU9p6Pch+XD+Tc19ZjYYtYw+TD8gY8
	 h4Baom+wzyScCFW1kmUgIxBWRvJKt3CmfsL2pa0sSXx+ANb2g7GpHd2Oo+m1V8pI5sfPU
	 Gw7SylKOdtUu4XTakic1+r7GnqcZviN63TxpRYPb/kLMdRBG1LaNf9/Lq+RSWY5Z0GAy9
	 /Xp86VQqJCfmP3pfPLvLdluYdRpQbkxLj5yPt+anfVR72DhbxFywF94BmALkwstNkzAWI
	 sv5jnjzpn82jz85tTiDv3NBRR0qA/MslZcWqjk0tC5HfhZTql9VDHqaV4/6j3BHmXVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=hsVPnz+zf3WC4IO/K1J6uUe2EwqPeHCn1T1WGEZqsb4=;
	b=ieNObDDsSKwNimAmW1yBxCMS/TUQtkcZC6HV7bqTbWkWFdhjyzVQvN+thtVJSpXZpEAe
	 WfHnW1M4MkKr0P4tYCbryPShFj3DUzl1HaYQRJK8GcisKErXwyrUK176+fTQ+q0z81T/c
	 LyLc8D2Px3/A1dPCF+M6F4QTSVLf2RebeMcsL67a0ilPbSvLm4nuVuAyxxgwdjYtQ4neR
	 4m4VwIzyXZCe3FOQWNmgI/sv7b8TOitqlU/OYYADBUNfd1YtIZPREl5JwPC3Pc6xYcJW0
	 vCMvN4UY9iCrVQiHVfzd1LioREUzOukn4r+6YecKVty8lBBuu0d22Sz0bcof5cJTGug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyWboOC+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B7A606A32F;
	Fri,  4 Dec 2026 13:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyWboOC+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE991F0092C;
	Fri,  4 Dec 2026 13:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392590;
	bh=hsVPnz+zf3WC4IO/K1J6uUe2EwqPeHCn1T1WGEZqsb4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jyWboOC+yUxnJD0ovC1sN27z6X9Z44D83DTvh6SMNEpKGDsA+ZGZ1bXwrOOojoVLM
	 B3DEEm8rc4JhzjitvCNV83Asj/Ni8SNzoxbsO+HzA1GcOAHonO08SPlWHJBd+i9C+q
	 RTgTGXAIDV051qYTnoQnQZcwA4BhrQxIClgXk5xhuc2BoNAVq+Xn4e9Vx6S3Bn4A+e
	 DEtOidUBKff1vPOTd/Hv2jyY/2aUnwFPTO6L0ztEUeXA/IpTCBdq7lzWuFECuGevty
	 i+Toq7zr/1kWCzP16zww3OUJ/Wfz9ZDB8DujQKf0HeESW2gumIh+GAI8AYYY5gJRC0
	 yyp8bdoeuyQ9w==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Vitaly Wool <vitaly.wool@konsulko.se>
Cc: Boqun Feng <boqun@kernel.org>, ens Axboe <axboe@kernel.dk>, Miguel
 Ojeda <ojeda@kernel.org>, Gary Guo <gary@garyguo.net>, Bjorn Roy Baron
 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur Ozkan <work@onurozkan.dev>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, Igor
 Belousov <igor.b@beldev.am>, Vitaly Wool <vitaly.wool@konsulko.se>
Subject: Re: [PATCH] rnull: fix bytes_to_sectors()
In-Reply-To: <20261204103451.232899-1-vitaly.wool@konsulko.se>
References: <Gj0wwnPVxoBwx6TV4-bTOWgyjWi8-3W1Kf-qEivwu7dnDywFnNGObaGfPlQlP1q1CtChU-Rw3MzS3S6okKRxFg==@protonmail.internalid>
 <20261204103451.232899-1-vitaly.wool@konsulko.se>
Date: Fri, 04 Dec 2026 14:51:40 +0100
Message-ID: <87zeul5f2r.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Vitaly Wool" <vitaly.wool@konsulko.se> writes:

> From: Igor Belousov <igor.b@beldev.am>
>
> bytes_to_sectors() shifts the byte count left by SECTOR_SHIFT instead of
> right, so it returns bytes * 512 * 512 instead of bytes / 512. Fix that.
>
> Signed-off-by: Igor Belousov <igor.b@beldev.am>
> Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>

This is not targeting upstream code.

Thanks for fixing this, I'll apply it to my rnull tree.

Best regards,
Andreas Hindborg



