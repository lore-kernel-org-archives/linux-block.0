Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174309;
	b=H71vv07KNQqhlmsKYqis5AXK37SDG5G+Wlns4xU1z/nmmu0lzpWAu0af16onYa2DKGtY
	 YzBJ2H14xGqu8CfYnJDngAZLg7Q0rITG/D20iFr0eu07wf/fvVghCZ0f1s1xWu89ev3YJ
	 11W3qne7BoaBgfjc6PlAXeoAbcvi6J8DMmaGj4mYFVoBdAnz3j+aLBi2Y3tk9xh1UZ9d5
	 vGJZSlil0xIzDR5yl1yQVVH7p11ezQB3Cmw0ZTdbtdgWU0dE2ujLtD5DIH7i3xYAvVyOT
	 Mrcv67sCRW2lWlwTl0sW0ikVXXSdc3n/izbCs8Z8PeUvXelrp6OCYq+E9lLuigsAZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
	b=djxLclhhk6LicKjBkUNgT6Z/x9JzZ4uPbY6ZUcCx2hRBmrfHH8imsdbgdO5z2cEC6HM0
	 4uAFgnDRWpld3f2eLh4kBIemKqSMrn/mHlfaMEb3QR/zW7NoR3UdfWSwU/1rDuajzGWpX
	 Uksyv3Zi1F/k5tG40QyHxMkc0wfKzmJByHXEpTQKEJwpqZLK7Ta7D4qLpbC6nKdGssHW6
	 ReXAPSEhpoixResSYsGEX9v0IOSP5l5xi8cGakP/EsF49AvHPuXEiOVFLDxzKjVBB3Nbf
	 J4r1uO9AfqIBGG3UQnVOrdDOgWjCiUyWpKVLG4nDqtuza/okox+Dtm6PoCslxD6u5kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55681606A329
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 15:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55681606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-57309bd40b1so1292143b6e.3
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 07:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174308; x=1797779108; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=wLwGaz46OOM6iL1Quf8+oN+BMekXcRUZsNhnEZ3H0GLTUKskW0ssSh2zG9+f3bgyOq
         UtHJJOIcz9b3lkZ7Brx4U0UgQGr2PpXhxuuvz7mGQlrQfS8bOEysCSoxnq2ii1Mnqavy
         q5SSilEU6JxotvjxEr9/vmO51BaeoxF4mPi6deDOY5OFs/pH/GoMHL0tTiJn03VPPXDM
         82EuEFb/vtKuq96n8A3W55qu6DkDDIm2jsbo1VLeqYLB6JvN+7Mg3bMp32p4eIXtCxHp
         uiI7vtrHjfqSMXsprmhYNcTg8eqLrnwuhWSGdNZ0wP//NKLHQOS0zEDqxDg3X04Ps2Hs
         6qiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174308; x=1797779108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=v3f9MwfpCE7nSvI8iCG9LEwu8SxcG+ATnNsif0P1+9MK7zLdl8NlZOcxa8TO6OwsW0
         8BTwdQadP/ib43/l0DcaGC9x3wEg4zPTsKTOcgv0izlQWi7vUHwdTgpXYfeliwN4914y
         FHlOOeRvGLGtJmI28CiptoFaiQoOtf2MX5hYfuacNdVYVem+TaXBzNvkKR3yszOSSMXh
         3SbCyeGTCzssI/CUbHvatjuGf7HsFRaUTpjOji+gtfealhKP9AR33tEEPXWZ5JrLTY9m
         GBJpN1dcNBgtrzGN9UvP/SPnrTpxGnna3BFAQ2U3nqS4FP21ZTU0akvaJ2kawLwsYZfY
         OpLQ==
X-Forwarded-Encrypted: i=1; AL+hErEvxs8GMuBiwi+aKS/BNX+g/aRxpOUBXk9jyOryLO2M6i1i5Fw93T1nn1p+hV91Cd1pJnrPgwrYJGWCbw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LZDl5+Bvr6Uf/VFlwxPSGxnIuBr1agFAlCZo+t5hxiQH4gwDJ
	/WiOCfVuGMKaKvhX3qbcbB3QivlNrF9clwzs4I9PPDXBBKTBMtRoe8se6JaowcWkJvygrw==
X-Gm-Gg: AZFdTZdxRPCRQIAIozKxAwjE9bjN446NAs37jeB6UrQpXEhzJXGb9K90hRjT06gmWzM
	LhNEVin/yNPmE6HC1RzX+sQnOLGFFUfAA6nyXz6sSOJod77qcQ2GjZOoa4CtLOL67yypFkfHSbq
	3HpP+m74ft/RuMqOqDzoX2YStkVQRWCwYPBmgYZRuyt27Wtl0cKZakNGsFpRNXQXptrKnREWDVX
	TcxvBLRZ7q2Cc8LqysKC868AH3VARUfKPohGn3G3E9sThBLPVZl3FyFkgixaFWpdbC+fHbzFJhL
	7FzAZZtOApt4/KtB6SAjgyzP02L1+ql2GQGYgzLGtbFSF54y4sqMQ5aR6v/rG4VOroynOpyvykK
	9/auYZ6R6UA24R82IrM/lVIg2zN7XTLV6NfghXjk9EcRD03sVyZ8x9SrTWWX6jrPkS28deI1VYS
	EU0npJohJ8cFNTh3QiQdnBL0w2/jnjcNa4qlvzcffrN64EhXnba4GT3+Fhh/jkxTgdyMOh+kGYM
	42qoTZpYaOmsFX2BCesDld/R4ICoEeVYKN6P5wERTdiqLv8F7XvbzlSfiAHDatcY57zRR+hlk80
	EMEDqnSzYNpMqI2iPaSJVk1RlvuuRw233Dbm1k8kLHw8Pv6owCNpEDaoZ+U/sSIEnErBNWpgwKE
	vrEGf+Fe3sYxCIyoja9AToGnzunkCoEWbu8rE3RMGizrmQJ3p+SbXs9I=
X-Received: by 2002:a05:6808:c234:b0:57f:a59:3db5 with SMTP id 5614622812f47-57fe9a6e78amr5818269b6e.14.1797174308200;
        Sun, 13 Dec 2026 07:05:08 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm4013333b6e.1.2026.12.13.07.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:05:07 -0800 (PST)
Date: Sun, 13 Dec 2026 16:04:40 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] selftests: ublk: test shmem zero copy with
 NEED_GET_DATA
Message-ID: <ax60CIIRVeiMUukT@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140605.955215aed5d442f4@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213140605.955215aed5d442f4@gmail.com>

On Sun, Dec 13, 2026 at 09:06:05AM -0500, Peter Graham wrote:
> +if ! _have_program fio; then
> +	echo "SKIP: fio not available"
> +	_cleanup_test
> +	_show_result "$TID" "$UBLK_SKIP_CODE"
> +fi

The EXIT trap cleans up everything, so the skip branches can just
'exit "$UBLK_SKIP_CODE"' after the echo, as test_shmemzc_01.sh does.

> +	flags=$("${UBLK_PROG}" list -n "${dev_id}" | awk '/flags 0x/ {
> +		for (i = 1; i <= NF; i++)
> +			if ($i == "flags") { print $(i + 1); exit }
> +	}')

Please make it a helper in test_common.sh, next to
_get_ublk_dev_state():

	_get_ublk_dev_flags() {
		${UBLK_PROG} list -n "$1" | grep "flags" | awk '{print $9}'
	}

Otherwise looks fine. The test fails without patch 1 and passes with it
here.

Thanks,
Ming
