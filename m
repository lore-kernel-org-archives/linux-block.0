Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649771;
	b=sXshyKjzrWTSzmmwVjIEzlWBrYZvnEPetpTq6kHJe63U23EbTkKOEsUr6qyHbs0Aw4zW
	 cj+zT4LIEZ5YXz9DIFGNGznSCcn4nKhvMxazk55nppiRTvGXk6AF9j4rClbWBzWHkJtmH
	 pIETAU9qbbITwKZPTUC5LFuUpAW41ERwgSJM1zkGaRHCo+T6FTkh+mogZhRYdRiuF5A+L
	 fnuE/zTiAkQD+FAVn0FzXUdTpKQEDvnMurV0jqQ11AM/YxXyLGk0mDRjuivzf4qcVJDmt
	 MCuCX4OCpDp+Nn11/vKZBxQwQMQcqetDa2hXK46jAElbKOoXXBlL/SI4pvYr4XOqRHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649771;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=0xppM1pFMV8lSpYvNQsgKPfv7Ej2zAfTgR9UXS0mNcg=;
	b=pWQqd5Z2uRFd6iQ6t1dh+0m4rdt4aUS56ovjFXedEHtRgmfkdMqeIebLEn3wofPAQiW+
	 Gr+uBz/1I2Q7qPF7O51ACPkwCKr7HLjnhQJssxveaJRm3Sk7QMNpoIQQJS8bAfOVjmgyA
	 dRa71l/evRBSGxn4rnKSt0+eb6onbVdr2KpJFytozS+Ux9Mg0dVEXKY1XT7A5TUhHl8wg
	 5HYMvT/Mm7T2WU61ybSoj91DVnyINPSNiSn3XedPhu5Gswo2Ox3eP+vh4I1CmEOICLLYU
	 ZkI55+aBoeY/IBgNK2fsPAh92yjvzsoc3XBGhsw8MiGZN0WQqvXvTLLc6U2+P90uRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=p0mFYbLV;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=p0mFYbLV;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AB2606A33B;
	Mon,  7 Dec 2026 13:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28AB2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=p0mFYbLV;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=p0mFYbLV
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 613576123D;
	Mon,  7 Dec 2026 13:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796649769; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=0xppM1pFMV8lSpYvNQsgKPfv7Ej2zAfTgR9UXS0mNcg=;
	b=p0mFYbLVmmGa1lXhqDKOmr3Js7Q6dsWljFWvG6LEixNYI2L/G9IxxkexJeiM0EOtfn7NW7
	phZPwsBlGuU0n9BdY9FVN1OWz5qswkOSCTC98IjViBnSNnGPld18H+ozVbu4lM/DFI9jTq
	y8IqKOTmY9D0y4EHl2MYhHbaRS6Nb7s=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796649769; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=0xppM1pFMV8lSpYvNQsgKPfv7Ej2zAfTgR9UXS0mNcg=;
	b=p0mFYbLVmmGa1lXhqDKOmr3Js7Q6dsWljFWvG6LEixNYI2L/G9IxxkexJeiM0EOtfn7NW7
	phZPwsBlGuU0n9BdY9FVN1OWz5qswkOSCTC98IjViBnSNnGPld18H+ozVbu4lM/DFI9jTq
	y8IqKOTmY9D0y4EHl2MYhHbaRS6Nb7s=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F37A913A22;
	Mon,  7 Dec 2026 13:22:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id QeW/MyizFmvuJwAAD6G6ig
	(envelope-from <jgross@suse.com>); Mon, 07 Dec 2026 13:22:48 +0000
Message-ID: <1579443d-d87c-4b5a-82ba-3e5715491b71@suse.com>
Date: Mon, 7 Dec 2026 14:22:48 +0100
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/blkback: Fix memory leak in xen_blkif_init()
To: Haoxiang Li <haoxiang_li2024@163.com>, roger@xenproject.org,
 axboe@kernel.dk, jeremy.fitzhardinge@citrix.com, konrad.wilk@oracle.com
Cc: xen-devel@lists.xenproject.org, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261117131114.1393829-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261117131114.1393829-1-haoxiang_li2024@163.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------HqegLdjbh5B73gXZLnrMcrll"
X-Spamd-Result: default: False [-9.84 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	NEURAL_SPAM_LONG(3.45)[0.986];
	BAYES_HAM(-3.00)[99.99%];
	SIGNED_PGP(-2.00)[];
	MIME_BASE64_TEXT_BOGUS(1.00)[];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_BASE64_TEXT(0.10)[];
	XM_UA_NO_VERSION(0.01)[];
	ARC_NA(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	FREEMAIL_TO(0.00)[163.com,xenproject.org,kernel.dk,citrix.com,oracle.com];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	RCPT_COUNT_SEVEN(0.00)[8];
	FREEMAIL_ENVRCPT(0.00)[163.com];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	HAS_ATTACHMENT(0.00)[]
X-Spam-Score: -9.84
X-Spam-Level: 
X-Spam-Flag: NO

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------HqegLdjbh5B73gXZLnrMcrll
Content-Type: multipart/mixed; boundary="------------96sMLGyZCy26rAgxE0gphgty";
 protected-headers="v1"; hp="clear"
Message-ID: <1579443d-d87c-4b5a-82ba-3e5715491b71@suse.com>
Date: Mon, 7 Dec 2026 14:22:48 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/blkback: Fix memory leak in xen_blkif_init()
To: Haoxiang Li <haoxiang_li2024@163.com>, roger@xenproject.org,
 axboe@kernel.dk, jeremy.fitzhardinge@citrix.com, konrad.wilk@oracle.com
Cc: xen-devel@lists.xenproject.org, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261117131114.1393829-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Juergen Gross <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261117131114.1393829-1-haoxiang_li2024@163.com>

--------------96sMLGyZCy26rAgxE0gphgty
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTcuMTEuMjYgMTQ6MTEsIEhhb3hpYW5nIExpIHdyb3RlOg0KPiBJZiB4ZW5fYmxraWZf
eGVuYnVzX2luaXQoKSBmYWlscywgeGVuX2Jsa2lmX2luaXQoKSByZXR1cm5zIHdpdGhvdXQN
Cj4gZGVzdHJveWluZyB0aGUgc2xhYiBjYWNoZSBjcmVhdGVkIGJ5IHhlbl9ibGtpZl9pbnRl
cmZhY2VfaW5pdCgpLg0KPiANCj4gQ2FsbCB4ZW5fYmxraWZfaW50ZXJmYWNlX2ZpbmkoKSBv
biB0aGlzIGVycm9yIHBhdGguDQo+IA0KPiBGaXhlczogODc3MGIyNjgzZjlmICgiRml4IGNv
bXBpbGUgd2FybmluZ3M6IGlnbm9yaW5nIHJldHVybiB2YWx1ZSBvZiAneGVuYnVzX3JlZ2lz
dGVyX2JhY2tlbmQnIC4uIikNCj4gU2lnbmVkLW9mZi1ieTogSGFveGlhbmcgTGkgPGhhb3hp
YW5nX2xpMjAyNEAxNjMuY29tPg0KUmV2aWV3ZWQtYnk6IEp1ZXJnZW4gR3Jvc3MgPGpncm9z
c0BzdXNlLmNvbT4NCg0KDQpKdWVyZ2VuDQo=

--------------96sMLGyZCy26rAgxE0gphgty--

--------------HqegLdjbh5B73gXZLnrMcrll
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsWsygFAwAAAAAACgkQsN6d1ii/Ey+N
Dgf/TVx2RfoCgR06iQ2H/2Euz8+7wF+piB+j6i/TTVIXprwiUakvwMzXtcIJjUdbdRxUj5Xlqp1f
3Hp/YP+EYVLR2DnxaHkfkIe96Fh4juDzHxnkArr7ma8p3fZDNw/XfLuczxLAqxfLEDVHStp9Vf/Y
MO2S4cwvB4OEbR/e+gL8lgjCtceQXQ1Ivf5tSiu0q8c4DM50W75Gz6rJUMzYOh9hZFYJ9vKBt7Hj
fS639BFKPzlFLJgvXYP0PnTXJtSQbWGaIOkp646C2iYqdnm1SwDvp+/idEozGO5EFiaceGc0hU4f
nGtpTJwdKxffw4yWAmzxVELW+wpixadBr5phnk0PCA==
=CN+z
-----END PGP SIGNATURE-----

--------------HqegLdjbh5B73gXZLnrMcrll--
