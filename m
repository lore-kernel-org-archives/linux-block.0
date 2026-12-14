Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260887;
	b=c1daRc4CqxEsE+7JjEIfDPpuIBHmR1gqk0PGpKtKclCmoEowNzGlT3xL5mwjzyQjQrxw
	 3VX1Vw8nH1ugqQtzJVsKtW6TiyDfIHOvuP4yEitUW2b9fPYRfo1IRf8k7mPs2FtFcCXUl
	 9KOWpSLODhguDICN2oLHnQoVad929A5xXPzHNq3dUGiDFTS/6YezSsfIrnuZD8IK7fTdW
	 X8RK4qEvntPvWLYFsJNrQ4VzK4gWo9pHeijMYhx2Bu8J6xLE9hXRvkzTPHzdm9UopfcjU
	 PBbWhYhGu2oJgL7ZjnvVUY2MWWFsgUTOs6O9NdZHKjVQMtIhnud+LlNbZXzuwN0NsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260887;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=0vzIkM90cO8FBHHxZrgYvXZXAzrUAUJZDCsjlkPQp0M=;
	b=Oi2Kl/qtg1smBYPclSpiIfNS1s887K2cFuBp4v2YCPXjc3VxFixYHSTJv39jjiooBc/b
	 NOkKIPVnAi+I9DiCsD56E5LpKkDzZXNAUOq/lAOPpt96T6AOLdoVdftHf4hyylU7iYOi7
	 4DBaZMkHVYZrcV0WKjAA5bVMdbAqVm6QsFVzlIuWgPwGg8XRSihQtGLceZMKKg3D/e9we
	 Kt2PTc6JrA8pZucuhOQtQgkv45b2mfByMXmGMIkW0B3VErK+j8OJ6KvJUdrTzNTbiJ67P
	 KqqjjINfDBh0a5pd7fbu9vafjuU9m9znxbEGl3wrWH4/nK9ae0OBwIBDdJi1w/xsxHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FOBMXQfK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TSavt17N;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18246606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 15:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18246606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=FOBMXQfK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TSavt17N
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 57E9813802AD
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:08:06 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:08:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260886;
	 x=1797264486; bh=0vzIkM90cO8FBHHxZrgYvXZXAzrUAUJZDCsjlkPQp0M=; b=
	FOBMXQfKClFjU8tLtvWvrwMdn2KiZOWmUDociC6659GZdZ/2f1zZyxtA8gyzqXzu
	2nVDOraSsMVzfDGNWxfAa4MtdHRVI0+cTFPaVShhdEoEuwYuzgeCakWJObmVZX2f
	c5gAlkmIcqwuVxjsmwI5j9rLrPNG1oQqYMzORhAq8/ERDXB23Iqgt21k1VQMwOwm
	FVAav719wkuwh9XeOXQmJczJ+hUdlaB1O19JJ0E4XhZ4Xibc7Vg66TB3J0mKP73q
	Ognod+ZIRvRZJ/mMAXPs25Xpvi9+tEM8CVLcqQtt0TkZ3G9nLM77PqMBFM77gd1M
	0jGGtbA3Fc1TDPHQzoHTPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260886; x=
	1797264486; bh=0vzIkM90cO8FBHHxZrgYvXZXAzrUAUJZDCsjlkPQp0M=; b=T
	Savt17Nkpdx33RhxR1NcHAY0Ct/LEYif9U3pfLRPXgFKPMdSJ5TKMN6rr6ufiz+f
	XGqCDpytjedkg9dXIS0t7fW+jPiWPEUdzCm7iDFd5k4cR2E0rE8UZGHUu4Hx3Uyn
	r+Jy0S0aENul0gWLWniD5wE8tknIy94m+qVOjnf7T2bIBya8CjDVm6G/mK9HQrwk
	flxiunnluVbbbdfr92w97J6T33R9JWKp0BPE41fjCFY6yLzfIftnYwIvWVYzLTcP
	13jGiKOmgjU2lLLET34bZ62q/IDCdMvwzA2SHiekfJSvywc6ytxyaoj1RTbTxbn3
	OLpDmSv0FoyEvIoS+LF7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260886; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWJsb2NrQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:oe1z6FCjoxrTQZ4VneO898u8qXJdLBet/LZVvf6rIzXYRxB
	eMhgJnhv1GkKGuyRta6yv53mVMSHZq65DfwZfQWE+89Ewb2wit/WPHYIFoCEcX90
	7ZGeM8zDxIYH3TrOH8QgsSMYOOd+2APFNjPORuj0joOTpmbAH6eBOXNtB3LqlyZh
	phXIiaH9GJ2YD3usRsUTNczzQozq1pIONWQwRT56b5mhmvvGpYtsBbrHIpsgQX9F
	1NSBLz9WG79nQ/7Wd3YkDALGEVGaYScZX/6vdNUmqZ2CgxlW+hzQ9LjKolVEwutR
	BlgbQ47iTui1abYuBT4fGsosXTJY/++giJcdeKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+0HVB/ZbS8qz0O4BVukQ33J29O/MjunxllKia0qVWk8=:69xsKRlgH3fvB84kYC25QXBv54F7B+CFYxXe1PDRgpw=;
X-ME-Sender: <xms:VQYga26FxdIFbHS1DKZKCMwp8Wja41yaEa8C0iFA2PHsYTRZKT7CkA>
    <xme:VQYga6t38XTmCCsfEFuO5bXx6So2-8dhk5QuinWkOVm_NF6iowlTS45p541khpj0i
    FxeEHdThcRHFkg51OIdH7vR_VuKmxBxQDnzIzLTpe2oUmAfPv7r96_R>
X-ME-Proxy-Cause: dmFkZTEdGjx8lnjUdG6RNJShv/jS9e2FvbFPBKdjqyjxQHj7AiCPEfA+v5BEYZzFgF+sfS
    i1LXwQLVbFhuO95sarnEhfEvxxDI/46S+Rs+X4SveHTpA7m7Qw9sp8B1AXKo4pHr7j4TLl
    keCm9sgEe7IVQwP9tPxcrrwINSpYw98dsUxpgr9QhvJ72cCKjUkVlIquu20HNSdKR0bLmc
    ba3ip/YtIWZMsuWShP6QUDyFEikIX11z4vNeFR25HoKDhQZUv/bP7bgnujdTT8r9oI5gf2
    4iDmVT+yH9h4pNHCEkoVIAYCWJE97vhMaDsOv4F0qhNaV10QpcCTizdlOtWSTw6OtjsWbs
    4Gyps5T4QeCj1e+DsQWRR0yrNzRMCecenmyl5/3FL3d85fdk9IRpkZkIBRUPigQ3uTOFaJ
    1xguigoLq4qxoZk5/ml4QN/BiCc2IKDO09eOCyTc7B9LeTxOs+Rv934Xcmy8SK+RQW6FR5
    GKStfnclDpUDPWhnEgcD6jCkL90RCp/htn2pokXvW4ULiGCzD3XO5JF9H1rUTPz2MJHPuk
    TDiNZaSBjbZMi7kp5iMgUGx26EAwUUYDlQ9T0gpxi9JE3aWRAU2iPYN6904zq+tvPGk8s6
    QID2nDaONNcsAkW6GpdxrxzqNxcnZuGX3pal9nc0z+y6WiYlSPHXYbCVm0xA
X-ME-Proxy: <xmx:VQYga1o0hXKXs2i-U480LV1k3M8g4KfKkYvX5S6Ux9oubExDLxk1Zg>
    <xmx:VQYga6MGbPERs6NsZPKTUMiz_gR_8lP8iVg_Mh9KXmW8y0e3j48swA>
    <xmx:VQYga10aV9i5p1GTBT2kxhhncfHsZWtEt4DTmtpjhISnB6I8_wY-0Q>
    <xmx:VQYgaxB9DmDZntWjW78Fv1GYz7j6q0nFkzPydmpp84Ngxm6NHNVUAQ>
    <xmx:VQYgawEeqLbQd73H6TKZ3C9r-2pQNvzQeqlpo2On7aBYS44_5XoZfu9I>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 2A6ABB6006F; Mon, 14 Dec 2026 10:08:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ag9BOIgO047g
Date: Mon, 14 Dec 2026 10:07:44 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Brahmajit Das" <listout@listout.xyz>
Cc: "Jens Axboe" <axboe@kernel.dk>,
 "Deepanshu Kartikey" <kartikey406@gmail.com>,
 "Eric Dumazet" <edumazet@kernel.org>, linux-block@vger.kernel.org,
 nbd@other.debian.org, "Brahmajit Das" <bdas@suse.de>,
 syzbot+38cb8629e443a9be91ff@syzkaller.appspotmail.com
Message-Id: <1797239854.456428ba999af512@bacik.io>
In-Reply-To: <20261214084930.204893-1-listout@listout.xyz>
References: <6b10099c.3ba11d86.1c9c77.0033.GAE@google.com>
 <20261214084930.204893-1-listout@listout.xyz>
Subject: Re: [PATCH] nbd: refuse sockets whose lock cannot be reclassified
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026 at 02:19:30PM +0530, Brahmajit Das wrote:
> So fail with -EBUSY instead of using a socket that lockdep cannot tell
> apart from all other sockets. This only changes behaviour with
> CONFIG_DEBUG_LOCK_ALLOC, and user space can retry.

I'd rather not have NBD_SET_SOCK fail at random because lockdep is on.  A
packet at the wrong time is enough, if the other end sends 64 bytes every
ms I get that in 5 of 3000 calls.

The real problem is also still there, we reinitialize the socket's spinlock
while somebody else can take it.  If another process reads from the socket,
I get "BUG: spinlock already unlocked" with and without your patch.

You're right about lock_set_class(), but that's only because of the name,
so can we keep that?  Something like

	lock_sock(sk);
	sk_owner_set(sk, THIS_MODULE);
	lock_set_class(&sk->sk_lock.dep_map, sk->sk_lock.dep_map.name,
		       &nbd_key[i], 0, _RET_IP_);
	release_sock(sk);

That works for me, but I haven't tried it with syzbot's reproducer.  Thanks,

Josef
