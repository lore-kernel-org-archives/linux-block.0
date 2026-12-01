Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155210;
	b=XB3OCwkL+eBJkaXz3HEf8p2ki0yYGsUbiXBH4S+quimF2SS63soLDDQUZVVsBbU9Zggw
	 75aHmE+N0x/oVWN09MvCNuI8GQ2s8BLu16ckGMdpjCEBQcf+KS4nOtup7u6wWkY9ImCRM
	 rv1NCY7f6nJs41vwu3+Nc+sfzkqBr1ZNYTQR3wZ/MzSWNDbRBz6ZWvS6Hhm1Xj6IxF2fJ
	 t3WWhkvKRURU5cLuHVYwgrFl+9nlxr6O0F2YpfVAtiIdUPSuCbsjpBrzOG412E0mSTBtH
	 9c5zqfOvM79OZ6pk/ZGT86cr9eKUJGn63iEjUytAJSU/2N0VSiOX74lYF5MDrVXn+Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
	b=weR43LzxY4cG1KCae+VLNRLmmT7tfpcJ9cdUI3WeKjzPNUM8W6S7BueVGqUVW1sEJngG
	 O65Qttq5UXgPHQihpoU2ARIy+c7lkU/QgxSMQMNlpEWlkaHpbVRuJxvuTB/053RV1h//U
	 22zcDVAiEqjsK3NhKXxdQPWaEl2oU6LZfsHNjDmATzu3P3/eQtRueRIokSmGCWptTB69g
	 KQ5HQa3CMtdfkQVfZuJpNnjbecXlE8tIosBX366VFBmqjiSPfDqbX80V5gTivwnnlai8X
	 h6+PujRpncinBTc9OnE15Q3xtXGf7/dpQKdAkTEvoIL3w3jsP2/oj124/PzPbM5iKfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=columbia.edu;
	spf=pass smtp.mailfrom=columbia.edu;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=hU2aCm62;
	dkim=pass header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=lionmail header.b=S6ot2tYh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.74
Received: from mx0a-00364e01.pphosted.com (mx0a-00364e01.pphosted.com [148.163.135.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D20606A335
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 20:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D20606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=columbia.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=columbia.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=pps01 header.b=hU2aCm62;
	dkim=pass (2048-bit key, unprotected) header.d=columbia.edu header.i=@columbia.edu header.a=rsa-sha256 header.s=lionmail header.b=S6ot2tYh
Received: from pps.filterd (m0167070.ppops.net [127.0.0.1])
	by mx0a-00364e01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JXN6s2100235
	for <linux-block@vger.kernel.org>; Tue, 1 Dec 2026 15:00:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=columbia.edu; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps01; bh=iwRi
	upEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=; b=hU2aCm62SPJPW5+u8Ylo
	JrVL1zDikI1I0ea2JvASoCWk6hYG0Anl4UOGo98MvvJMvPL3LiOvrOKnYl7QNPdn
	wdlHZsDCiuZUJJCCOjiqQRxBkBrtUZ5CWsb5F5H2yDOVyyfpzVaB4yX6uSTp/8b/
	qwCtGrhNjcd0pdV+n4vZNw1c+/xA8vmNQHI7vC9z6/KPz2Bu93Frzpqlo+y1oNAZ
	XrCm14X/gAA0jf/8eqwW/RHcn9eFDHrcZLvDRzUhyDp6dwbUoJbEz7TSLKL/Cee9
	Meb8fKry2TglYYffxprxk3WyQzETbHX2IIuk+62gKhEqeaw8fKwPhPRMI/NWL+7h
	7g==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-00364e01.pphosted.com (PPS) with ESMTPS id 4ja376132j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 15:00:04 -0500 (EST)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4cbf700ddccso8950151b6e.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 12:00:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155203; cv=none;
        d=google.com; s=arc-20260327;
        b=iH73FwjxgA9265jV0O4k0zHJ/fPbwbmmAbi1bvMJ3Ar53Qgpk3IyiYkwUUr7qRg0QI
         nWR4PdrrOOBA37wG7e++Kh/50/YbeRisi8xu3zrgbRSMj4iziUDVQIRCslaQHma4ig4k
         /XAk3erFmCKNI3JNArQ8MjAE6ttYV15ULthVGCAYfQRURefBJM3uPuH/N7h7y57oZgMj
         XMiT1Qhr3l19+QEtH309A3qGO1vHJRRyUNRnMy4+KTIKeUz3i1tcuzCkFKarjfK15NU1
         THCoK4ddm2NZ6MHgQSNSRvsCTTFKSXCfncA8jNvKwC7yKcnKqpOxwEjif4N6t32GTrbm
         S5Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        fh=e2bdcf1VicvvUPUC/TNfgsKlAJLffl58oPrGcWYN6Yo=;
        b=UfhJtI1gfs+JIE+gXhxAYsFxmsgZkWsc2hK5LL5KJCisnxaV9hWN1VQZlRRQgXkdh8
         gaL53FqMg2EP0iFOqzRb3Xx5BcROYxN8SolGTcfnGfQiZuvHvfIqMNhc9HWnaojE024C
         Zz6bIgUzpH2rUzcpFXHhvZ7E6RSFuseimI7HpDPBgd1+8HRmlZ0Y81ofgtr8Bb/KQXNW
         DGHvgN9md8/TtsGLetzDna4VhY+R7/z7N3cFksl4NVoZhiuj2ckBGfd3ckRHyg8Qsu90
         GKHEV1q6WWU9yrZOzBzyK5aVbdJqfEbCSGXPDDjp9Q0C4jKNjzGb4Sj2fSekoWRgMCkF
         p6Qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=columbia.edu; s=lionmail; t=1796155203; x=1796760003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        b=S6ot2tYh0e3nCyi9WcmKtfD9pXwBF7xUOjGQ+pcPKvkrZDROxllEMGT9QjIs/p7A8f
         PLVIqVrL661PNfuI1heguAcw0q4NAvhh4Qw/JhTtKTpGxckmyRGKZoya7cKVgipNjky/
         WNicS6IxwKBEy9zvQRLzz4E8QJq9xT1DIi4lzRSofXvtZY+1GZQlnHo+BjjALpeLUHml
         ez+v+K9N38V/LaBHtODHaTswSIM4tCBiabQASaOoo4/knbYsa80n/PZsuBZZ1UPUBOcG
         NpbU+p8kNkJr63T+cDKQwoWslHc+Wfp7nuCyvtvQUF/BpJReNydTgPoO/4/7hWpekdtF
         Ac8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155203; x=1796760003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwRiupEutoLo1c9DFQEgZDf+g7pg8REup7bieq4fGow=;
        b=VoLtxQf/qs6Pkz3B8MWLH0mpvEm5N8UKdERXAD9jqyb5MChufEwC33V2kKbMorxkT9
         YRwwBzbH4+UniIfdm3w1enPqLNDitQh2zHLTPRneg+MdCl3GaqZLpOeoOxtN52vJrDMg
         NiE7giUrMeslbQGl5NYUByl9kt4cGec2tzCDJG/bx5ecYHRI1JFYs+e1VSqLFdEnYOui
         /J0W18srF+Bs0ovLJaEL1M/DKBJtqaz1UTqcbvdBg/h1blj0alGAa3FS7PPsrbwX7JF1
         Rye67ZizK8Xm1ApgNQ5dXapwZTyzKTPWuM5c3+6qRq7FI++SKXhvKZp0K3KAlX99BbVH
         X7JA==
X-Forwarded-Encrypted: i=1; AL+hErEHwsFcmWJtXnI0t4VksSszL4XCY4D8omeHIkNXTYSaqb8Y4xPlE2MjlIlZsuSyF90mIK61Og0uQ7OPgw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+c7zSllF5LuIyghjTcv1qBz8fuLcbPieLsJ2z1WLa5rJBxJoZE
	qFnUmkvL5ZyS6/z2B89f6ucFzN4WWgoX0HamzVdVzNyTPbYX9NYXyMot5m2ktKJQXXAj6ADqc19
	5F5u75kVa+CeLmySmgghdMQpNtF1WVKA7FXkhCQ8grXl7TX2ej7fkUWpLfqEC+X8+ZAxhbIEudq
	NFakErm99wYa7sn8cinrLOEPGqwr/rdrI9DvY=
X-Gm-Gg: AZFdTZf8bMkeGlsvQjRxkOcByfmWjJN+Hk2WZNpXwfBSkTsY5N/nT2fNQIQ/B7AQ6Xg
	OKzG06UHRwP8HmdhAyLMnNrB8acjhPiNI5blPBK1MaWoIWn0o8FTHEC/ZqCLlQZ380h6TZvp3bc
	tpsmfWkXG6k94Gvq7VBmOwCgTb1CDrqLhaKkKr+9rSDJpaAA2Y+EOKAif+N9Je8SdvtGqH/o4aC
	j2Iy5lfx2Z7aoRKdVQFlqM4KXsYZhqEwcLpWIspYVeB+oQcmdLhBfxrAesPqrX/Ofk6mEy/Sfax
	3CCvHM2rhkOcFFmb8RSxnAYAyVk0CvEKQCj3r5RC+mF9hzAbflJL6LybpaI=
X-Received: by 2002:a05:6808:f13:b0:567:f784:f939 with SMTP id 5614622812f47-57a0bb54177mr33770355b6e.51.1796155203502;
        Tue, 01 Dec 2026 12:00:03 -0800 (PST)
X-Received: by 2002:a05:6808:f13:b0:567:f784:f939 with SMTP id
 5614622812f47-57a0bb54177mr33770333b6e.51.1796155203145; Tue, 01 Dec 2026
 12:00:03 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103-blk-mq-del-quiesce-lock-v1-1-04aa29a481f6@columbia.edu>
 <b7d03393-79a1-4457-8ddf-e0d141e4b3e9@linux.ibm.com> <c0a08333-c236-4e41-867f-d94bc34ede6b@columbia.edu>
 <b890e4d8-a1fe-48f5-b578-4d4332b16dc6@linux.ibm.com>
In-Reply-To: <b890e4d8-a1fe-48f5-b578-4d4332b16dc6@linux.ibm.com>
From: Mani Tofigh <mt4022@columbia.edu>
Date: Tue, 1 Dec 2026 14:59:51 -0500
X-Gm-Features: Aa3M54pUQZpHphNKBoYTFptwr4_8Y1j102bfcsQ-qd87PUQRhgrIiTJYp5YLuQE
Message-ID: <CAE2e9Oz62kUCufdzBNkY+ujPugkustCzA0Lyj=jkNZ9Oubv3zQ@mail.gmail.com>
Subject: Re: [PATCH] blk-mq: take quiesce_lock when removing a queue from the
 tag set
To: Nilay Shroff <nilay@linux.ibm.com>
Cc: Jens Axboe <axboe@kernel.dk>,
        Mohamed Khalfella <mkhalfella@purestorage.com>,
        Keith Busch <kbusch@kernel.org>, Ming Lei <tom.leiming@gmail.com>,
        Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
        Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
        linux-kernel@vger.kernel.org, tz2294@columbia.edu,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: poThh80zXoEibUcL_cyXKdYzKzaxvAaY
X-Proofpoint-ORIG-GUID: poThh80zXoEibUcL_cyXKdYzKzaxvAaY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXx4yULpi7lkQH
 g6sSWQklcm/MJ3L2KbfZ0h+jmYCBHBCrDYc1xeC9rGoh9JCGQdxds/wlaujgORiGTBEg5FQEMJK
 yc1mwzzsieaaFsnVRtEN7LQhWEBCvnHq99ygFPq2JXW2/RZCy5LX
X-Authority-Analysis: v=2.4 cv=E/dYNqdl c=1 sm=1 tr=0 ts=6b0f2744 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=A0y_DWxS2BwA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Da8U98TiO7q1upZEImrf:22 a=svvvyxlR1OQQkelhaPoB:22 a=VnNF1IyMAAAA:8
 a=MiCkWXD84bel_eh0FugA:9 a=QEXdDO2ut3YA:10 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXzoIua9bfhkiW
 ABEP3qmxcSARefE/6Eb8KlmPeYqH++/3wqZ6OcacRoWmHnUHRmeOki6y8szpmiViaArH/PlLAkQ
 nI/SJ2sHrBKAUqUd0zyqXsKLBLVCzgULDd9BZ6NZcxN5r+b6ToZxs7myWZS7fm2gIVRgnAI0Nq7
 bBsYeccqg4vRmG6BPcMCcHua7kmR2p3Z9cYpwZaI/WCnVl8eF4p7zzPK6jvUAB48EU8WOo8IK0A
 yA1xESTvKjRzqWZE53YvVj23U5XP6ZENltIPG4YAtFFoQm/bhH6tM0vfclIT1znambwzEq7+JuL
 OvzwsUH5O2ZPNrPOsEB80OK21iqgx5s7FVofTInVzEh5DJQV9ktTYuYt2Kr+ohh8bBidGW7m/4a
 Z1wC8c0RqLQKdh/yZy72IHzcP1ddyBrAkpaOBSs668cKp87ZoDUjzI44HtdAO3UPtkSb7PQFyaa
 Evl3SHJY1dG2kHas14w==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11983
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 spamscore=0 bulkscore=10 adultscore=0
 lowpriorityscore=10 malwarescore=0 suspectscore=0 priorityscore=1501
 impostorscore=10 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010079

Hi Nilay,

Sorry this fell through the cracks. Yes, I've been pretty swamped
recently so please feel free to take this if you have the cycles.

Thanks a lot!
Mani

On Tue, Dec 1, 2026 at 5:54=E2=80=AFAM Nilay Shroff <nilay@linux.ibm.com> w=
rote:
>
> Hi Mani, A gentle reminder.=E2=80=8A.=E2=80=8A. On 11/6/26 9:=E2=80=8A47 =
PM, Mani Tofigh wrote: > > > On 11/4/26 8:=E2=80=8A19 AM, Nilay Shroff wrot=
e: >> Now that set->quiesce_lock serializes both traversal of set->tag_list=
 >> in blk_mq_[un]quiesce_tagset()
> ZjQcmQRYFpfptBannerStart
> This Message Is From an External Sender
> This message came from outside your organization.
>
> ZjQcmQRYFpfptBannerEnd
>
> Hi Mani,
>
> A gentle reminder...
>
> On 11/6/26 9:47 PM, Mani Tofigh wrote:
> >
> >
> > On 11/4/26 8:19 AM, Nilay Shroff wrote:
> >> Now that set->quiesce_lock serializes both traversal of set->tag_list
> >> in blk_mq_[un]quiesce_tagset() as well as modifications in
> >> blk_mq_[add|del]_queue_tag_set(), do we still need RCU protection for
> >> this list?
> >
> >
> > I don't think so.  The quiesce walks are the only users that don't
> > hold tag_list_lock and I didn't find any other reader of the list in
> > block or drivers.
> >
> >
> > I'd like to keep this fix minimal for stable though.  I'll drop the RCU
> > and add the __guarded_by() annotations as a separate cleanup.
> >
>
> I just saw that now the changes were merged upstream as well as picked up
> for stable, are you planning to address the above comment? or if in case
> you're busy, I can help fix it. Let me know.
>
> Thanks,
> --Nilay
>
>
