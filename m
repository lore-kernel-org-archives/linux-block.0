Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317983;
	b=Az5u1QVuz52t9envQ2Seba+rbmKPMq5k/UH7RxCx70IsNTMXQGW5JhFymJRAXufwpOto
	 6U9cSyjf3I+YAUZzTDG/Wrk2HiXyvELrDKSeqnnxCKgbsKqYQhPtvWmQgNJHlymFw5M8T
	 EX5OdyCB5N3Usfc3TwLvnVr3YBEKHv+7IxCivqcemkYAs8QEl6SI8qL4oxFYTPb8fV/FW
	 m5bpy6iVWnTeTnU/+6sALW113opuVWJSFwugX1xnBgbw6HC0g/BCmdeQQfVqQN6/nTFaC
	 aqLKx3Uu8EyVfQ4mdiQtcIqdoVfrdGA/PvUQiuX2R0ETQPHA/tqz19kGzlVmCaGyipQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
	b=qAJSpM/gbm+gz70F8+i5jz0knMiKBLn5ISdnCbVfDCwu14h9cW2N7gVXLTTY4M9IbpaS
	 gL6AavkQRBn1Sgyjgik8JYojC2coHiA7oROCBNVA94aLRuJ3kyRKoAJAKWnHzevxOB+rc
	 EH7YRcImBroAhV2noDNIcw63JTiAfSBwZF/bmy7bUEueaufjsrhwTQ7DVi99r6TBznnqD
	 Sbr91pmwAuHOoMq/I2JuW2gCu09A5efFcLp/SqDsh1iK/18Kg+RUKUkK+57HXvYKS3r4b
	 5IxIdkDLMvvXTfnp0KiLROREERK0eyU1SqaLa6mrdTzVZzb5pcJs4SZDBge7QILXb1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ybco56/0";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3532A606A680
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 06:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3532A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybco56/0
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387609bc451so828577eec.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 22:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797317982; x=1797922782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
        b=ybco56/0Dc5Cm+RDOoBNOTb4zy06aed8OsyZwWLZSEiuQOShQP5pVMdbsEBo/Kins2
         it1oNv3C4DHCQICw4uCWohn7rI4iV9c822yJKMP18Fwl5uX2Eo6IcNncACouMXVv9z06
         CdlDyRtOQ+OB5JFELhJljfRumP8yQ9iZpJHoXfz8dLeAvu1l0RVXs/VYlDbGbaMGjxgJ
         6+kiKGUPizhsEzibGkAlbrwM3xNK3vxGpX9Fc0MYLpm5GDFT1qd7GSaiF+fSvGexOw/q
         rnj/qMg7f5hspjWNuzs8019rfcxd11UNbajcfQSdmK+NBi5u5SUIsHBPK5/bht93x5g9
         PGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317982; x=1797922782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6+qlY7sRadr4xJrz2AkY5T6hhYhgWsIwliLVE7D2+NE=;
        b=EwIxV2siGHBmPYzY/kcF/FzXyE56hax1T9/94qhT1BYopS09frHp2DoOVuDLlSVGvd
         c4igatRFsh1aoXer/qK2NNfudRADOHKJs2euVNw55nbBjy41cuNNr1mdP8SKmA7xeAuh
         2y1+jIwuJ0sm9Get/YMrt4cYlw4q2/GXPjhlEKrrE40B670n6P3b0DfvAXuq8tRXlKqv
         o9CTBgkNYYvkgC+ZgScF70Ng7lbG/kDQxO+STZZX7zI5X5/tOxXC3CGIOV+oLXLQDSvU
         g85UcWWki9592YB+ICWOo77OcruKR4nFDCSChUVjVKHHpO4UfdzSza+KjwPaYzWNbqHE
         zeTQ==
X-Forwarded-Encrypted: i=1; AL+hErFULlpzV5zL68sB0CzIZBkjn5LJv2U7xV/3SWyDPecIudrg+zPNSPsNktsYCLh440eY245S07B7B/qReQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uElcSYU5cTAoiODNmOjxsIRIbkVB8NoAWaxAK6ELn8oBBBjt4Ei
	wV+tU5m3T9rwpXvCZlkSpmw5QF3xqfUfpqn/XXAMJ/UDQ87UvyyVyFeC
X-Gm-Gg: AZFdTZcUIYT+ToC/3xdBX2+nsKGCzaU5iAAn39zmHRe0ULJLiFAaC9VR+kQeQLcqDn9
	wGIdtD2vz9XMMq1kPYfgzr+fKNTtgtLfPsF3wWgF+oF+deKMrICfG0jXt7Gx+yPu9sSg+iND9Ef
	Qp3V1Vbd8LICQFRRUMz17Z5rdmAUkZcdtJsz4cBBueWjZ0GPbuVZQHA1FBXh0iwQ4+wtyJr04qi
	mF/0YhdOu95oR8sL2iG9tPD8vo3EYUddeLZgWvkqF0dHViBgDsydV+aKtBQixzw5VLbohMdi2Wx
	VAZF5SZgG/6CfcGJhNtkJBZsL1in07eHiEfUoxkLdGpZIrsn2W0zS8IkU6TMXPTTrJscYKiTl4o
	3Vm7ZomGabMEl/tUdtHL2kjHHhV8CdMYrifWhjeLiuZf2xQgGPAYIs95fM5x7TAgTEdL7g32YXA
	Lm+9Ei9NO5dzadH4z7pgeeMtRrvQ9ulf/JLSH7CKxWKcvwBuqk5dRsPHsCEmUKlb1KQqOomXZdl
	hpjYf/woNdweJ/tJlINgXCDNkA27CPSfs3mi9Eftem5LwU2ipYc0t0AyLMMAwHkvYTI6YJFTcWb
	LGpcH6xsu49/LAWb8rrh8sG+5ixEdok3iH84R14uA3Gl2NsN8g==
X-Received: by 2002:a05:7300:5410:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38a4495421emr937820eec.9.1797317982255;
        Mon, 14 Dec 2026 22:59:42 -0800 (PST)
Received: from annie-ProLiant-DL380-Gen11.. ([119.204.109.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm2910682eec.8.2026.12.14.22.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:59:41 -0800 (PST)
From: Annie Kim <pulpannie@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Annie Kim <pulpannie@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] virtio_blk: validate zone append sector from device
Date: Tue, 15 Dec 2026 15:59:35 +0900
Message-ID: <20261215065936.3243693-1-pulpannie@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123084701.2616027-1-pulpannie@gmail.com>
References: <20261123084701.2616027-1-pulpannie@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Michael,

Gentle ping on this patch. It still applies cleanly to current mainline.

Please let me know if anything else is needed from my side.

Thanks,
Hyokyung
