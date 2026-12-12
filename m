Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797046588;
	b=ct70dwkBc0wrPQNNUxG6jl5VPTvOwLEHjGN/VGe+fACI24eTSfTpJB3pK9Z8aTFt5/aJ
	 zCFx96pzxeDKsSA12fZjwAnPGrLqYa2+6ahTLkzwZ2brAW01eF7CS0A1ds4DopawJR+vk
	 FOeh3EuUN0fmCs2+brxAOpiDzPFWJWk+OfKQkNDpNt3arlAluUYRfoxpIiKZ+BqM8CopR
	 U/tbHY6C/sqt9wJtt7NjtkzIsl7Uf4TYmICYJSl/Pt9AkCG6m6cjx1EG0ZN+OP/6DZWOL
	 651eGTlU63Atvozs8F/0KW69ff46sFGMbRISjbVc7BcNPUnyNhR1qRmUZychWScrHgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046588;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZLhTK6WO3oz1FHBcKVFdGsrUa0BpuQysIO0dQNc/z3U=;
	b=ZpEHmDLmuJRIqcB3X4yR+xq4gtCinsGm3+ppu/3+scTzLi55L1z8zoF3EuHUly0uHpOU
	 Qt07yX93h74RzYDkC6enq180ZPDx9VRd9hvkwZzXYBiLJT8qGrDxHd14xpWdGta1qmPoo
	 yEtGtH3HwZIlMG+cGwEdZH6WV6k2Dh0p4u8f1nHopNfnkJwOAvAXAvLXiInfRJc1ZQ2uD
	 44kM4M5ad1K4iXxQ0z74xfcvrHG3amEuNtMnGY9E9MAvktTHPkXB9i4reNPqymOLdiL41
	 ylil7FXHlTgD7V6DV81+qHh1T4+7yys68XVhCQs54hfSKimvaIgfYPVZ45CxHndSS3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THHP23n6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640E7606A31A;
	Sat, 12 Dec 2026 03:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THHP23n6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797046588;
	b=tUtBWpsI8DcatuZkuJuKn51+pN7zdebp3JH580791BmAnZ/0d9JkeTeYmdeDNnLbTyD0
	 h7SRSwPIe5DOuXCzcFE6IXa3WiOSL7r4+D0OKeoRmyqwzG4tM6eXgNfeDFYZ1OjanHVeS
	 QVtPVYAp66KmSrjjqOGtKxJydy/3naV0SrWZf+hxK1dQ7lIFiR9eUIzCbJHGh02nVWnL8
	 n2rPg2fWwQv54CmYLavPqgjJ/xCDedt2IGTfbAPm23/bgTGHDnkIWneUytInb7k2VTPHv
	 a+Kek3jtav4/T6DRrsucjeYy/vAo1PCBvLzqM1G9tJQy8kI8Q0a0ADc4/eGBaevL5FA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797046588;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZLhTK6WO3oz1FHBcKVFdGsrUa0BpuQysIO0dQNc/z3U=;
	b=3sOhqBfb/axG3TvDgU4Zpvib9YkmPyKwS3Lc4zwlk/wOxUVExdWhAWL4rZ0SG5NkXPGI
	 7w6mULaXI+wobRwOy+qxExia8ITJA25V9IDHylwvucXht//PI/HrQxcf3xQNofH3XYBXf
	 /YuWgQr2Xa4j+VTr6xzvuH/b95MCgZdd1VdYz8yHx6jkFz3xGOhv4xs5K116jAKPJSh/+
	 MFvlrCXBd9w1mY18JVII/fJyAbmX8wXrD9KjH9p03BCmaaaXnJkip2AOT4FUdBygnZh42
	 J8j2lghbLBi65I0xRng5iY8kwnFO4k8AGEYY9/QbxTQYUFbLC3QjkDM+AUolwNkQ3lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE0A61F00936;
	Sat, 12 Dec 2026 03:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046588;
	bh=ZLhTK6WO3oz1FHBcKVFdGsrUa0BpuQysIO0dQNc/z3U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=THHP23n6ZoDUkozta3oCghMM59Lo+CDqpnLH/IaZEYV9EzqlOBg6JHn0ENpk0t0qQ
	 QPcPbzvyuzhVquFTHCOFuaCW572vCIE0FyuEly2oS76H2Wp/nti802up/2dR4cJrmV
	 z0hEA4EvYbS/tyGChTr4gSa2dgAJg7KWq9NTwzNFMg6uG4H3P8Jw+UDZZZlvNuLUql
	 Yw19Uu0uBu31PI3VKf4M7bd9ncJEBxBL0MoL1liJ8SFynjIEyyynk3jOF3yUESiMxl
	 jfHkJpMdmvB/9mFtLvT3Pvzn00sxxrt3qCdvC8smYm8eTD3AxTDFotykbp9GlEB6dk
	 9dAceVY8rjStw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A42A52C2A;
	Sat, 12 Dec 2026 03:36:27 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.12.y 0/2] Two blk-mq fixes for 6.12.y
Date: Sat, 12 Dec 2026 03:33:20 +0000
Message-Id: <20261212-blkmq-612-v1-0-331bc7ad0c1b@certik.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIDAHGsC/z2NSwrCQBBErxJ6bcd0g4F4FXExn44ZjROdjqKE3
 N0ZBXdVj0fVAiopiMK+WiDJM2iYYi60qcANJp4Eg88duOGWmBjteLneMWc0TjrfM+2o6SD7tyR
 9eH23DtDWxPUbjj+uD3sWN5ehYlqjgjaZ6IaCVKKfp2nEwrf/A1jXD0uh0eyfAAAA
X-Change-ID: 20261212-blkmq-612-ace9df215109
To: stable@vger.kernel.org
Cc: Ming Lei <ming.lei@redhat.com>, Jens Axboe <axboe@kernel.dk>, 
 Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046400; l=1218;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=TDutJ5aVDqvht/gXYLevZIMwOvDWsF2pVPVAvuT0CuM=;
 b=RkkmHSgDGQBplrwdjUrD/8MIUB2/L2raGmMX4sfYaGfsMLioWn4RDZl0LJZMkGjvuhsoRfl44
 ivIzzdddSv5CrXeuBmnaq5B2Z0PSA635krA8yBTXujF+pl18NBS+vDk
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

These backport the fix for CVE-2026-139120 with its upstream ordering
prerequisite. Queue setup in blk_mq_init_allocated_queue() reads
set->nr_hw_queues, the tags and the maps while a concurrent
blk_mq_update_nr_hw_queues() can change them; patch 2 takes
tag_list_lock across the setup, and patch 1 moves the tag set
registration so that works.

Tested on v6.12.121: allmodconfig W=1 build of block/blk-mq.o, base vs
patched, no new warnings. The patched kernel boots under QEMU/KVM and
sets up queues on null_blk devices (nullb0, nullb1). The race itself was
not reproduced; the locking was checked against the source.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Josef Bacik (1):
      blk-mq: set up a queue under tag_list_lock

Ming Lei (1):
      block: move blk_mq_add_queue_tag_set() after blk_mq_map_swqueue()

 block/blk-mq.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)
---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261212-blkmq-612-ace9df215109

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


