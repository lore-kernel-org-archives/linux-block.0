Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655346;
	b=jBWSMIgGJo92tjeLRBNf69x5sSaaiWE+iNlg8pKDqBC5YFoBjPbNOwb4+4fqJr6RBzL7
	 mlpwlpQkOUQHBsK43lXYmwBv/Jn7Vt3mCQeCzJGHusWKPlvVj51Xxxx0es6QJMo/6ZVAy
	 9l5989o9RR0VYtX/EA0IHLq2CPxkjEKRPb0lmSabVpHgE1RD2WFfUQgbE2gu6TYqfs3P3
	 a+V12/d3oqy4/Ia11nNVJWcqg3sed1QpTZCaEctMSxBmmgB3iwB9hPb+korGkLVacjApi
	 i+Q29lsiw9V6DriqiIqRusouqi+y30SfqFKYxd2ie0TP0MRBb/cOH0KFrrxKcYjubCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655346;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=/dDBLqrx0NJwD8nyFuIe8BStCuwG7bGrGNjc5sp1c+E=;
	b=0/Y3B1E5raUq27X8s8RFDto299FFDuZkhe0YY9j2v1/V+ZkeDwi+Y1rscIqKEnOVmFx3
	 wJaO0ifnZuE2CeOoXTLVR5rB17dz8bAk66EVI/y/OqRkM+K5l4tsZUWkzCYQtuY5AlOHP
	 jbJ6kbPtPkgIHxcBJpaBYTSyIgstG3j7+LvjjybgFWu2GBnJVRJquZbrmO6gVlrwJ/zba
	 PASnlccaUcFStKW7zYt0ba7QnF8iOJXqx+T0jLSA+EtViw4REfHrTQbFdnsddUxKwdZYm
	 4xeO3ClpjQBWYYWw32m3qAwLklKhm+YAbZughFf0oMvRl4IHhHQir9jUf8weUKT9LPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OJglhKTN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gN06dx7j;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFD0606A68F
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 14:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AFD0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OJglhKTN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gN06dx7j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796655342;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/dDBLqrx0NJwD8nyFuIe8BStCuwG7bGrGNjc5sp1c+E=;
	b=OJglhKTN38RfP4EcynvmRSiNpJwEvxqvbba/CU76/UfP6qCC5iF8xc9RrjobQYwEMpxgzR
	S4kQLoa4SBeTrPzMbsqNiqUH4XTAxrzDXOHHPbFleXEvVal5sBVCpGNdbXOoafhmTpWnFe
	+UBtuSnzs4Oj8XCgU7j1EX9dt6lIIiI=
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-638-RZT4K9m2PyOn-jtg-WcXsA-1; Mon, 7 Dec 2026 14:55:40 +0000
X-MC-Unique: RZT4K9m2PyOn-jtg-WcXsA-1
X-Mimecast-MFC-AGG-ID: RZT4K9m2PyOn-jtg-WcXsA_1796655339
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f02470d521so1905793e0c.2
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 06:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796655339; x=1797260139; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/dDBLqrx0NJwD8nyFuIe8BStCuwG7bGrGNjc5sp1c+E=;
        b=gN06dx7j34ElQRPo8h8Zr7KuV9+buN1TYFbj/cbKy0EIgT+bIFLkYX1nIyxe5I5xv5
         igjTvs6SJ9PYBZ3Tb+Ldx3hY2MbBwrThDJSlxfzpEP9PMJBobSwnbO/++rlx2MHWfHHM
         SX71J8CQsWKUzDUwuNGkbEE//ffexsWoT6GKcg5qu8MGTBjgzr2Aac4oQVUw+rNOXGe7
         RLoB/MsF68E393q7UTLBNZc1mY0grapTkN3JouQ9XupB60chNW6i+AZnUPZEWh6rkVt4
         MGORMnSMuyhNdqgfp31d3wxyQXRf1ngJNhy3zWU3ng6mF+EKy+79XWsfIHJrsAGJD0BU
         fbgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655339; x=1797260139;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dDBLqrx0NJwD8nyFuIe8BStCuwG7bGrGNjc5sp1c+E=;
        b=2dGRWQ0iR795l81a0hVHdp3IUJYMaGdAwfHyb7hUG7Xo1ubjTbHfQbr2HwMn7z7zzL
         QzqresHeGtTffW1wQa7fJb6W3GEvCDcmo508j2UbdrtotFipN/JjsNXmyqIYyQeGgYyg
         Hfvz+f6sIOrU74dvzYRJyxB19HTFJXriMitZLJUelkzddQ7PWdC/KyuKpbuoGO1f5wv6
         ag90FALyYngoe7GUMhNoy2IENkZxWxf1ULPbbRKa/XIYaL3kC5bc2oD38FUlkUYDD08Z
         d56Cjok37xjelC4oY9VVEEkgk8s+w3RAVWSYA5LEBdheoHlfmb2Dr9E7Ud102rfA1vj8
         38RQ==
X-Forwarded-Encrypted: i=1; AL+hErFzHV+u0yBz/mVCYQfUuEqGZKZvfJgjncXXA1v4MAPy/35sSD0RhZ2FvbTyPET8JJ1B0i29mH0TpruJyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHswULQBxJEwaf8FKyZxSPS/Rc1pZ9AbVVBh79rCFINwPNYtN5C
	OBvPwsao4IdgaOnwHYK7bhiYS8UFXdgOxVaGaAD5BUL3TCJcWAE3DcAyFV+sabEaHZIkdaZrc2g
	vwYHEnsbLCdZg/lNnJq7QFl2ZwDjaOG+ucYCSPkmhqt7Gt9nK41pUlMOKXWoTTOGg
X-Gm-Gg: AZFdTZe6yY3toqy70XhM3ealqmq24IK2WC9OMGp6W7Aamz35O93CeAxwqpf/eaDjjf/
	Ulaj5hOilI3PY3gaEBT/lpnswdq4GFud5Y7DLB83bNn/qMZXUqkvge2Xbnx0nSbJK4dcOSKEMQA
	fN+vSpmrgz+YAD2WxtqLi/H5v8zI0fqlW0w8lwN3PXKLybbLBuZk2gzmK8dDYR5c3fqzxwiaXDm
	mA0PMU7PnQCm9pyWSpa4LCdRcYN4fF717pz0XgNyLRpWfFcl8hqSWZlQxrPicvZWIlQIsOpkeoG
	tfFt9ISulasN0V8b/9IWxSnvd8jNFMZR7r9BLIBqf1W2Q14hjQEevCnhX7EZts43eCPiWMzO7dH
	mQr3dvNrbUWMhFfD9wUwePwsNDR7C5URIdkN10E6IHFVJiVxgc/B1M/DbXlyItW097xbshqu1Gu
	wbE8dPVP6YzpibBYd8M+OMwvaVe21HLllyUUPfk2oDjUWqB1DWsPS48wmmKFKxpSj6mO8zozc=
X-Received: by 2002:a05:6122:d1b:b0:5f0:464f:32d3 with SMTP id 71dfb90a1353d-5f0464f3ab0mr326197e0c.11.1796655339062;
        Mon, 07 Dec 2026 06:55:39 -0800 (PST)
X-Received: by 2002:a05:6122:d1b:b0:5f0:464f:32d3 with SMTP id 71dfb90a1353d-5f0464f3ab0mr326175e0c.11.1796655338405;
        Mon, 07 Dec 2026 06:55:38 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d1fe5a2sm6086031e0c.2.2026.12.07.06.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:55:37 -0800 (PST)
Message-ID: <24bdde86205142ec5e6b08546a12c297e311126a.camel@redhat.com>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since
 "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu
 <baolu.lu@linux.dev>,  Bart Van Assche <bvanassche@acm.org>, Lu Baolu
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel
 <joro@8bytes.org>, 70sp <70sp@protonmail.com>, Damien Le Moal
 <dlemoal@kernel.org>,  Jens Axboe <axboe@kernel.dk>,
 regressions@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org,  David Woodhouse <dwmw2@infradead.org>, Will
 Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>,  Johnathan
 Chan <johnathanc@novasilicon.dev>
Date: Mon, 07 Dec 2026 09:55:33 -0500
In-Reply-To: <2DB1AA7A-ED46-4E7B-83CC-3DE5483D0DFB@posteo.de>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
	 <awSs5Cw3hFkf4O4T@ryzen>
	 <ec36d13e-e4c2-4bfb-8b50-69d4a1628839@leemhuis.info>
	 <87b1bbd8-8113-4890-8623-738b19a9cc7b@leemhuis.info>
	 <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org>
	 <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com>
	 <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com>
	 <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org>
	 <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev>
	 <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info>
	 <82B1AB2F-EC1F-4A79-B791-9C14FAFD6F62@posteo.de>
	 <b60754d048d6eea9bcf8efcbc17fa3b822a374e5.camel@redhat.com>
	 <8be5db5c24af59ff7f83a1b9de978953@posteo.de>
	 <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com>
	 <2DB1AA7A-ED46-4E7B-83CC-3DE5483D0DFB@posteo.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-07 at 12:10 +0000, Tobias Laas wrote:
> Am 06.12.2026 15:25 schrieb Laurence Oberman:
> > On Sun, 2026-12-06 at 13:06 +0000, Tobias Laas wrote:
> > > Am 04.12.2026 14:22 schrieb Laurence Oberman:
> > > > On Fri, 2026-12-04 at 12:47 +0000, Tobias Laas wrote:
> > > > > Am 4. Dezember 2026 09:51:41 MEZ schrieb Thorsten Leemhuis
> > > > > <regressions@leemhuis.info>:
> > > > > > On 12/1/26 10:04, Baolu Lu wrote:
> > > > > > > I noticed that there is a similar fix here
> > > > > > >=20
> > > > > > > https://lore.kernel.org/linux-iommu/20260929151832.80069-1
> > > > > > > -
> > > > > > > johnathanc@novasilicon.dev/
> > > > > >=20
> > > > > > I might have missed something, but it looks like this is
> > > > > > stalled
> > > > > > again.
> > > > > > And no wonder, even I feel uncertain here, as there are
> > > > > > multiple
> > > > > > threads
> > > > > > and fixes (some of them similar) for the problem. Will
> > > > > > likely
> > > > > > be
> > > > > > similar
> > > > > > for maintainers, so I suspect none will take a closer look
> > > > > > at
> > > > > > those
> > > > > > fixes unless someone re-submits one as the agreed on path
> > > > > > forward
> > > > > > freshly, containing all Reported-by and Links to earlier
> > > > > > discussions
> > > > > > (the one from Bart gets close already from what I see,
> > > > > > unless I
> > > > > > missed/misunderstood something, which is quite possible).
> > > > > >=20
> > > > > > Baolu Lu, could you maybe take care of this, given that you
> > > > > > authored the
> > > > > > culprit, even if that was quite a while ago? Unless
> > > > > > somebody
> > > > > > has a
> > > > > > better idea.
> > > > > Hi Thorsten,
> > > > >=20
> > > > > I am afraid it is not clear yet whether superpages also need
> > > > > to
> > > > > be
> > > > > disabled when the iGFX is disabled.
> > > > > Please bear with me. I would like to test this over the
> > > > > weekend.
> > > > >=20
> > > > > Best regards,
> > > > > Tobias Laas
> > > > >=20
> > > > > > Ciao, Thorsten
> > > >=20
> > > > Hi Tobias,
> > > >=20
> > > > Thanks, that is a useful thing to settle, because Bart's
> > > > generalized
> > > > patch keys on the iGPU being present: with the iGPU disabled in
> > > > BIOS,
> > > > 00:02.0 normally disappears and the quirk does not trigger, so
> > > > superpages stay enabled.
> > > >=20
> > > > A suggested test, so the result answers the question directly:
> > > >=20
> > > > =C2=A0 1. Disable the iGPU in BIOS, boot an unpatched kernel with
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 intel_iommu=3Don (no sp_off) and the defau=
lt 4 MiB cap.
> > > > =C2=A0 2. Capture:
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dmesg | grep -E 'DMAR: (DRHD|d=
mar[0-9])'
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 lspci -s 00:02.0
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 It would be interesting to see whether the=
 BIOS then drops
> > > > the
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 igfx DRHD entirely and/or changes CAP.SLLP=
S on the
> > > > remaining
> > > > unit.
> > > Hi Laurence,
> > >=20
> > > with Bart's patch (v1) applied and the igfx enabled, dmesg | grep
> > > DMAR
> > > shows:
> > > [=C2=A0=C2=A0=C2=A0 0.007882] ACPI: DMAR 0x00000000AD612860 0000B8 (v=
01 INTEL=C2=A0
> > > BDW=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > 00000001 INTL 00000001)
> > > [=C2=A0=C2=A0=C2=A0 0.007894] ACPI: Reserving DMAR table memory at [m=
em
> > > 0xad612860-0xad612917]
> > > [=C2=A0=C2=A0=C2=A0 0.018342] DMAR: IOMMU enabled
> > > [=C2=A0=C2=A0=C2=A0 0.060021] DMAR: Host address width 39
> > > [=C2=A0=C2=A0=C2=A0 0.060023] DMAR: DRHD base: 0x000000fed90000 flags=
: 0x0
> > > [=C2=A0=C2=A0=C2=A0 0.060028] DMAR: dmar0: reg_base_addr fed90000 ver=
 1:0 cap
> > > c0000020660462 ecap f0101a
> > > [=C2=A0=C2=A0=C2=A0 0.060032] DMAR: DRHD base: 0x000000fed91000 flags=
: 0x1
> > > [=C2=A0=C2=A0=C2=A0 0.060036] DMAR: dmar1: reg_base_addr fed91000 ver=
 1:0 cap
> > > d2008c20660462 ecap f010da
> > > [=C2=A0=C2=A0=C2=A0 0.060039] DMAR: RMRR base: 0x000000ade9f000 end:
> > > 0x000000adeadfff
> > > [=C2=A0=C2=A0=C2=A0 0.060042] DMAR: RMRR base: 0x000000af000000 end:
> > > 0x000000bf1fffff
> > > [=C2=A0=C2=A0=C2=A0 0.060045] DMAR-IR: IOAPIC id 8 under DRHD base=C2=
=A0 0xfed91000
> > > IOMMU
> > > 1
> > > [=C2=A0=C2=A0=C2=A0 0.060048] DMAR-IR: HPET id 0 under DRHD base 0xfe=
d91000
> > > [=C2=A0=C2=A0=C2=A0 0.060050] DMAR-IR: x2apic is disabled because BIO=
S sets
> > > x2apic
> > > opt
> > > out bit.
> > > [=C2=A0=C2=A0=C2=A0 0.060051] DMAR-IR: Use 'intremap=3Dno_x2apic_opto=
ut' to
> > > override
> > > the
> > > BIOS setting.
> > > [=C2=A0=C2=A0=C2=A0 0.060535] DMAR-IR: Enabled IRQ remapping in xapic=
 mode
> > > [=C2=A0=C2=A0=C2=A0 2.264853] DMAR: No ATSR found
> > > [=C2=A0=C2=A0=C2=A0 2.264854] DMAR: No SATC found
> > > [=C2=A0=C2=A0=C2=A0 2.264857] DMAR: Disabling superpages on Haswell w=
ith
> > > integrated
> > > graphics
> > > [=C2=A0=C2=A0=C2=A0 2.264859] DMAR: dmar0: Using Queued invalidation
> > > [=C2=A0=C2=A0=C2=A0 2.264865] DMAR: dmar1: Using Queued invalidation
> > > [=C2=A0=C2=A0=C2=A0 2.267816] DMAR: Intel(R) Virtualization Technolog=
y for
> > > Directed
> > > I/O
> > > [=C2=A0=C2=A0=C2=A0 7.969686] i915 0000:00:02.0: [drm] DMAR active, d=
isabling
> > > use of
> > > stolen memory
> > > and with the igfx disabled:
> > > [=C2=A0=C2=A0=C2=A0 0.007714] ACPI: DMAR 0x00000000CE612860 000080 (v=
01 INTEL=C2=A0
> > > BDW=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > 00000001 INTL 00000001)
> > > [=C2=A0=C2=A0=C2=A0 0.007725] ACPI: Reserving DMAR table memory at [m=
em
> > > 0xce612860-0xce6128df]
> > > [=C2=A0=C2=A0=C2=A0 0.018851] DMAR: IOMMU enabled
> > > [=C2=A0=C2=A0=C2=A0 0.061424] DMAR: Host address width 39
> > > [=C2=A0=C2=A0=C2=A0 0.061426] DMAR: DRHD base: 0x000000fed90000 flags=
: 0x1
> > > [=C2=A0=C2=A0=C2=A0 0.061432] DMAR: dmar0: reg_base_addr fed90000 ver=
 1:0 cap
> > > d2008c20660462 ecap f010da
> > > [=C2=A0=C2=A0=C2=A0 0.061435] DMAR: RMRR base: 0x000000cee9f000 end:
> > > 0x000000ceeadfff
> > > [=C2=A0=C2=A0=C2=A0 0.061439] DMAR-IR: IOAPIC id 8 under DRHD base=C2=
=A0 0xfed90000
> > > IOMMU
> > > 0
> > > [=C2=A0=C2=A0=C2=A0 0.061442] DMAR-IR: HPET id 0 under DRHD base 0xfe=
d90000
> > > [=C2=A0=C2=A0=C2=A0 0.061444] DMAR-IR: x2apic is disabled because BIO=
S sets
> > > x2apic
> > > opt
> > > out bit.
> > > [=C2=A0=C2=A0=C2=A0 0.061445] DMAR-IR: Use 'intremap=3Dno_x2apic_opto=
ut' to
> > > override
> > > the
> > > BIOS setting.
> > > [=C2=A0=C2=A0=C2=A0 0.061727] DMAR-IR: Enabled IRQ remapping in xapic=
 mode
> > > [=C2=A0=C2=A0=C2=A0 2.272842] DMAR: No ATSR found
> > > [=C2=A0=C2=A0=C2=A0 2.272844] DMAR: No SATC found
> > > [=C2=A0=C2=A0=C2=A0 2.272847] DMAR: dmar0: Using Queued invalidation
> > > [=C2=A0=C2=A0=C2=A0 2.273427] DMAR: Intel(R) Virtualization Technolog=
y for
> > > Directed
> > > I/O
> > >=20
> > > This means that when the igfx is disabled in the BIOS, it drops
> > > the
> > > corresponding DMAR unit entirely, but the capabilities stay the
> > > same.
> > >=20
> > > > =C2=A0 3. Generate large I/O on the SATA SSD (normal boot plus a
> > > > large
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 sequential read is enough; with hugepages,=
 e.g.
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fio --name=3Dsp --filename=3D/=
dev/sdX --direct=3D1 --readonly
> > > > \
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --rw=
=3Dread --bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 \
> > > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 --ioen=
gine=3Dlibaio --runtime=3D30 --time_based
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 after echo 64 > /proc/sys/vm/nr_hugepages)=
 and check for
> > > > DMAR
> > > > =C2=A0=C2=A0=C2=A0=C2=A0 fault reason 0x0c.
> > > >=20
> > > > If that is clean, the quirk only needs to apply while the iGPU
> > > > is
> > > > enabled, which matches the datasheet wording and Bart's v2. If
> > > > it
> > > > still faults, the quirk would need to key on the platform
> > > > rather
> > > > than
> > > > on the presence of the iGPU.
> > > Yes this is clean: the quirk only needs to apply with the igfx
> > > enabled.
> > > To be honest, among the proposed patches, I like Johnathan's
> > > approach
> > > (
> > > https://lore.kernel.org/linux-iommu/20260929151832.80069-1-johnathanc=
@novasilicon.dev/
> > > =C2=A0
> > > ) with the PCI fixup header best, because it runs earlier during
> > > boot
> > > than =C5=A0imon and Bart's approach:
> > > [=C2=A0=C2=A0=C2=A0 0.007754] ACPI: DMAR 0x00000000AD612860 0000B8 (v=
01 INTEL=C2=A0
> > > BDW=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > 00000001 INTL 00000001)
> > > [=C2=A0=C2=A0=C2=A0 0.007766] ACPI: Reserving DMAR table memory at [m=
em
> > > 0xad612860-0xad612917]
> > > [=C2=A0=C2=A0=C2=A0 0.060655] DMAR: Host address width 39
> > > [=C2=A0=C2=A0=C2=A0 0.060657] DMAR: DRHD base: 0x000000fed90000 flags=
: 0x0
> > > [=C2=A0=C2=A0=C2=A0 0.060662] DMAR: dmar0: reg_base_addr fed90000 ver=
 1:0 cap
> > > c0000020660462 ecap f0101a
> > > [=C2=A0=C2=A0=C2=A0 0.060666] DMAR: DRHD base: 0x000000fed91000 flags=
: 0x1
> > > [=C2=A0=C2=A0=C2=A0 0.060670] DMAR: dmar1: reg_base_addr fed91000 ver=
 1:0 cap
> > > d2008c20660462 ecap f010da
> > > [=C2=A0=C2=A0=C2=A0 0.060673] DMAR: RMRR base: 0x000000ade9f000 end:
> > > 0x000000adeadfff
> > > [=C2=A0=C2=A0=C2=A0 0.060676] DMAR: RMRR base: 0x000000af000000 end:
> > > 0x000000bf1fffff
> > > [=C2=A0=C2=A0=C2=A0 0.060679] DMAR-IR: IOAPIC id 8 under DRHD base=C2=
=A0 0xfed91000
> > > IOMMU
> > > 1
> > > [=C2=A0=C2=A0=C2=A0 0.060682] DMAR-IR: HPET id 0 under DRHD base 0xfe=
d91000
> > > [=C2=A0=C2=A0=C2=A0 0.060684] DMAR-IR: x2apic is disabled because BIO=
S sets
> > > x2apic
> > > opt
> > > out bit.
> > > [=C2=A0=C2=A0=C2=A0 0.060685] DMAR-IR: Use 'intremap=3Dno_x2apic_opto=
ut' to
> > > override
> > > the
> > > BIOS setting.
> > > [=C2=A0=C2=A0=C2=A0 0.061156] DMAR-IR: Enabled IRQ remapping in xapic=
 mode
> > > [=C2=A0=C2=A0=C2=A0 0.209289] pci 0000:00:02.0: DMAR: Disabling IOMMU=
 superpages
> > > [=C2=A0=C2=A0=C2=A0 2.268829] DMAR: No ATSR found
> > > [=C2=A0=C2=A0=C2=A0 2.268830] DMAR: No SATC found
> > > [=C2=A0=C2=A0=C2=A0 2.268832] DMAR: dmar0: Using Queued invalidation
> > > [=C2=A0=C2=A0=C2=A0 2.268838] DMAR: dmar1: Using Queued invalidation
> > > [=C2=A0=C2=A0=C2=A0 2.271780] DMAR: Intel(R) Virtualization Technolog=
y for
> > > Directed
> > > I/O
> > > [=C2=A0=C2=A0=C2=A0 7.012104] i915 0000:00:02.0: [drm] DMAR active, d=
isabling
> > > use of
> > > stolen memory
> > >=20
> > > I have adapted it to match all Haswell igfx PCI IDs (see
> > > https://elixir.bootlin.com/linux/v7.4-rc2/source/include/drm/intel/pc=
iids.h#L266
> > > =C2=A0
> > > ) rather than the host bridge IDs, see below. I'd appreciate any
> > > feedback or suggestions for improvement.
> > >=20
> > > Best regards,
> > > Tobias Laas
> > >=20
> > > diff --git a/drivers/iommu/intel/iommu.c
> > > b/drivers/iommu/intel/iommu.c
> > > index 5a2e705a2f2e..28ead5dfa009 100644
> > > --- a/drivers/iommu/intel/iommu.c
> > > +++ b/drivers/iommu/intel/iommu.c
> > > [...]
> > > > I'm building Bart's generalized version now and will confirm it
> > > > is
> > > > a
> > > > no-op on a non-affected platform (Coffee Lake, both DRHDs
> > > > report
> > > > SLLPS =3D 2M|1G), as I did for the first version.
> > > >=20
> > > > Regards,
> > > > Laurence
> >=20
> >=20
> > Hi Tobias, =C5=A0imon,
> >=20
> > Thanks Tobias, that settles the scope: with the iGPU disabled the
> > BIOS drops the igfx DRHD, the remaining unit keeps the same SLLPS,
> > and
> > superpages work. So the quirk only needs to apply while the iGPU is
> > enabled, which both Bart's versions already do.
> >=20
> > =C5=A0imon, regarding the datasheet paragraph appearing from Ivy Bridge
> > to
> > Rocket Lake: one possible explanation is that the requirement only
> > matters when the igfx VT-d engine itself lacks superpage support,
> > and
> > that differs across generations. On Tobias's Haswell the igfx DRHD
> > reports SLLPS =3D 0 (cap c0000020660462). On my Coffee Lake (i7-8700)
> > the igfx DRHD (dmar0, scope 0000:00:02.0 only) reports SLLPS =3D
> > 2M|1G
> > (cap 1c0000c40660462), and the platform is not affected. If that
> > holds, only generations where the igfx engine lacks superpages and
> > the
> > BIOS left them enabled on the default engine would show the
> > problem.
> > dmar cap lines from an Ivy Bridge or Broadwell system with the iGPU
> > enabled would confirm or refute this.
> >=20
> > That is also the case for Bart's v2 checking the capabilities
> > rather
> > than CPU or device IDs: it covers any generation with that
> > combination
> > and skips the rest. For what it's worth, I tested v2 on v7.4-rc5 on
> > the Coffee Lake system: it does not trigger, superpages stay in use
> > (2 MiB leaf PDEs confirmed via domain_translation_struct), and
> > there
> > are no DMAR or ATA errors.
> >=20
> > Tobias, on the PCI fixup approach: I don't think running earlier
> > makes a functional difference, since intel_iommu_superpage is only
> > consulted when paging domains are allocated, after
> > intel_iommu_init().
> > The capability check also cannot run from a header fixup: the DRHD
> > device scopes are populated by dmar_dev_scope_init(), which walks
> > the
> > PCI devices after enumeration, so they are not available while the
> > header fixups run. The ID list is precise for Haswell, but would
> > miss
> > other generations if their igfx engines also report SLLPS =3D 0.
> > Small
> > thing: two lines in your diff end with a stray backslash after the
> > comment (0x0A1B and 0x0A1E).
> Hi Laurent,
>=20
> thank you very much for your support. By the way: I have also double
> checked when the DMAR errors with fault reason 0x0c first appear,
> either mounting the rootfs or running the test you suggested:
> echo 64 > /proc/sys/vm/nr_hugepages
> echo 8192 > /sys/block/sda/queue/max_sectors_kb
> fio --name=3Dsp --filename=3D/dev/sda --direct=3D1 --readonly --rw=3Dread=
 --
> bs=3D2M --iomem=3Dmmaphuge --iodepth=3D8 --ioengine=3Dlibaio --runtime=3D=
30 --
> time_based
>=20
> The relevant commit log is:
> c376a3456d8bef43ec556a98c0a04c35086c2737 iommu/vt-d: Remove
> domain_update_iommu_cap()
> a98db518dde246e01ead53617dc0a30d6aaa3752 iommu/vt-d: Enhance
> compatibility check for paging domain attach
> 9ecfcac1fe15e097cfd74663bcb8fbeaf3cc2910 iommu/vt-d: Remove unused
> domain_alloc callback
> 7c204426b81822ba768b3a5e5393b1489917fb84 iommu/vt-d: Add
> domain_alloc_paging support
> 8e929cb546ee42c9a61d24fae60605e9e3192354 Linux 6.12-rc3v6.12-rc3
>=20
> I can confirm =C5=A0imon's analysis ( see
> https://lore.kernel.org/all/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.in=
tel.com/
> =C2=A0) that this was introduced in commits c376a3456d8b or a98db518dde2 =
.
> Commit 9ecfcac1fe15e is fine, but at a98db518dde2 the kernel hangs,
> and c376a3456d8b shows the familiar patterns with fault reason 0x0c.
>=20
> Best regards,
> Tobias Laas
> > Lu, either approach fixes Tobias's system; it's your call which you
> > prefer.
> >=20
> > Regards,
> > Laurence
> >=20
Hi Tobias and others

Thanks for bisecting it, that matches the Fixes: c376a3456d8b tag in
Bart's patches. The hang at a98db518dde2 looks like an intermediate
state within that series rather than a separate problem.

To try to summarize where this stands, as I read the thread:

  - Root cause: on Haswell with the iGPU enabled, the igfx DRHD has
    no superpage support but the BIOS leaves CAP.SLLPS set on the
    default DRHD. Since c376a3456d8b (v6.13) superpages are no longer
    masked across DRHDs, and since 9b8b84879d4a (v6.17) block I/O
    produces 2 MiB mappings by default, which exposes it.
  - Scope: only with the iGPU enabled (Tobias's test with the iGPU
    disabled is clean).
  - Workaround: intel_iommu=3Don,sp_off.
  - Fix: a quirk disabling superpages in that configuration. There
    are three variants on the list (Bart's capability check,
    Johnathan's/Tobias's PCI fixup by device ID, =C5=A0imon's), all of
    which fix Tobias's system.

Remaining steps, as I see them:

  1. Lu: pick the preferred variant.
  2. =C5=A0imon or Bart (Lu asked =C5=A0imon to repost formally): post it a=
s a
     proper [PATCH] with Fixes: c376a3456d8b, Cc: stable, and the
     Reported-by/Closes tags for both reports.
  3. Tobias: confirm the final version on the Haswell system.

I'll check the final version is a no-op on my Coffee Lake system
when it's posted, and pick it up for our downstream backports once
merged. Otherwise I'll step back and leave the rest to the IOMMU
folks.

Regards,
Laurence
