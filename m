Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458427;
	b=5Jo1KpA4srTdJVPnEMNPqae0BRWlDvtuWA4kqrA5Rp3k/d5ZUCziERg6YTFbCrh8fWD3
	 /hPD771q2LVobO8f113Nxr96JHsbSlv/NbH7uernQEjhjxsgWf+4J9WrN8MXN45xt9x6E
	 AntEgZ8XS5BU9SYj4p/VtyEoJgU44v7gKSVUcDXLFZtNVMo30xb2AuBRf2lsLxAnIFuvz
	 mJMJlpTnrrcWjV8HYiLwOABhI8TuFG9IYgi85QEgR593qwl1yTSeAIOBYerU0Sz6b0GGn
	 YYLwxet4RyEvuIIzv0SsNaqxMG9o7pkHT0KGhJN+7usp5jvfjbPRiGKMWw1kFB9Fpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458427;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=Cl56CJuF4T/k2boE7wYbsu9LlSRtiAI1ju1iAZu3y5U=;
	b=l1+blTmYzTGNY983LY3t6UCNVQ3agwWkz88gSKcPMkOneypeT4N96pML2urN1agkt3Lx
	 Jqo7Kv6D/1fXfiwwPUg79vgcKSskMRKrtjGQxkUbT/J66mvb1evlFzNW+WfGlbfTfxkgl
	 dsuhAhbn8XDYKSMeWU+lurfLzalJ3TwxMJchCa57cUCYcrgy+hzCjddjz/BFv2SY3y/4I
	 3J7cKzWWLHy1+j0+BFqTPqnQV5JvBtqi3v+EX0zBJHECBZwSSyfA37EpCYGODnk3JGs73
	 OvXYrdl704cgT/71dA2iBn3W4Wf+JVv5KdV91oVjhaJStWTiJZWb+g7Dz5qPti6Y9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XJAkJUx+;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2A7606A33A
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 22:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB2A7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XJAkJUx+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797458422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Cl56CJuF4T/k2boE7wYbsu9LlSRtiAI1ju1iAZu3y5U=;
	b=XJAkJUx+HDQRT9WpIYJbwh8hLnT3QbdAl97xaSaDTsDXB1zaVE0SlHegi13gk9W8urE7Ld
	SWZyi41xo2FOawAO/m29LdO8W9vPnulXqlQjY+WcTE3TSzGnsNQJhaYNL8S5Yjt6EqoObN
	N9sohbmWed5zk3qpVXlg9DYJmwl+jao=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-661-VB6nwd6iMOGth559WR76hA-1; Wed,
 16 Dec 2026 22:00:18 +0000
X-MC-Unique: VB6nwd6iMOGth559WR76hA-1
X-Mimecast-MFC-AGG-ID: VB6nwd6iMOGth559WR76hA_1797458417
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 22665180054D;
	Wed, 16 Dec 2026 22:00:16 +0000 (UTC)
Received: from merkur.redhat.com (unknown [10.44.32.31])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C428D421;
	Wed, 16 Dec 2026 22:00:11 +0000 (UTC)
From: Kevin Wolf <kwolf@redhat.com>
To: virtualization@lists.linux.dev
Cc: kwolf@redhat.com,
	mst@redhat.com,
	jasowangio@gmail.com,
	pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	rjones@redhat.com,
	borntraeger@linux.ibm.com,
	manos.pitsidianakis@linaro.org,
	xuanzhuo@linux.alibaba.com,
	axboe@kernel.dk,
	linux-block@vger.kernel.org
Subject: [RFC PATCH 0/3] virtio-blk: Support extended device identifiers
Date: Wed, 16 Dec 2026 22:59:59 +0100
Message-ID: <20261216220002.165095-1-kwolf@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

So far, VIRTIO_BLK_T_GET_ID requests returned arbitrary ASCII strings
that were limited to 20 bytes and had no particular meaning attached.
Both of these properties are too limiting for some use cases.

While in theory, 20 ASCII bytes are enough to distinguish all devices of
a single machine, in practice users want descriptive names and sometimes
can't even freely choose the identifier. A common case is conversion of
an existing VM from a different device type while keeping the existing
(potentially longer) identifier so that the disk can still be recognised
with an identifier stored before the conversion.

A different use case involves identifying the disk with a WWID, which
should be separate from the serial and have a defined structure and
meaning. This is supported through the scsi_name device identifier.

The corresponding spec change proposal (v2) can be found here:
https://lore.kernel.org/virtio-comment/20261216202801.131054-1-kwolf@redhat.com/T/

git trees of the prototype implementation for Linux (this series) and
QEMU can be found at:

    https://gitlab.com/kmwolf/linux/-/commits/virtio-blk-serial
    https://gitlab.com/kmwolf/qemu/-/commits/virtio-blk-serial

This is an RFC patch series because the spec change is still pending.

Kevin Wolf (3):
  virtio-blk: Update header for VIRTIO_BLK_F_EXT_GET_ID
  virtio-blk: Support long serials
  virtio-blk: Support device_id and scsi_name

 include/uapi/linux/virtio_blk.h | 11 ++++-
 drivers/block/virtio_blk.c      | 82 +++++++++++++++++++++++++++++----
 2 files changed, 81 insertions(+), 12 deletions(-)

-- 
2.56.1

