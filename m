Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973775;
	b=RBGyzmCYm3HBukfNJdBcj6z57A9hTLnFDtkZHM/f4cChwczjsm9DvL2a3OtzcYqeGmAF
	 W+DtAxmaJ7ae7hPOpR80uuxR9CBzWvebch7THBD9J2kzcEAIA4GcSyJrCV2Dh8JDJp4ka
	 30zcSvlwTldYEEbeHrQti+0v2SbJ4iGBHjOnJjwYRhCcQ2C9NFIbrcSsWWSuZFeMLuHRd
	 NSdeHVPzhIjIJ1X3gYSZAssiT++GrYptektiFHT/oh4ntrdMXdKzHcFbdUOT7E2039tAj
	 MluimSeNSBR8qkBikCg9MUxYwpZaVFXcM7dka8/Ju/HU+LOhvvNoDwUVP3xGS5Mvz2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973775;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z50/uq2ndXkh1G8vFslXVZiMe3V++Xh2ayMvqy+x+7g=;
	b=XR87CvcXrfU1mtJBNe8iYMlemDd6Q4i58hXy90bVcDnutitpwQ2F+9LDqtSG/0JxsgCq
	 ioYkH+/w6XeoGYO5q2Jv+n/yK5BoWDs0JzSMoXOcXqKSjVIZumzHNFoi6ZC7gZSrdRzUA
	 Zdk0Xw3XqJ6xahvDY7Qa7oUIfkC34lAsN5em1vMKEGTanZk9L0NYVpbvnhP5UulO8wUFJ
	 Gs03WDzzTMdJSYOyDlHi5X+jnAISkLcVH2KFFKAvVQzz0vzAU69uDMCcqEfSRM8ePViAt
	 E5+l93qB7r9AnRrjKP1hHjq5lKIoS29d6csg73Ee/OAAcRojXPtJWYGcg/hsucqNE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OY1Os75E;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C54606A31A
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 21:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OY1Os75E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797973773; x=1798232973;
	bh=z50/uq2ndXkh1G8vFslXVZiMe3V++Xh2ayMvqy+x+7g=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=OY1Os75ElUZNMbpmkOpNz8GaNeGDlA4j841B7iV02uJkcPfsFznWFeH0T5sdOin1i
	 i6pVEEDJeAcFVNLGI2rvoHG58ExVOuTaul84zzQzkyrkohN6fcN6SH4bS/w+6OHLiJ
	 UEtuneWavClmBBIQ4vx00ob05kwCWSNeH1gKA3F/at42jS33f54YHTD6dr54MrHCrt
	 HrbZJixH5T+JXEnF6HlTivLV3CaiYFYmL9U1r0tUVxCMdBmzYWzZFZq/vlTBtiPXut
	 teoUvkz3a5JyhiBQpiyyViJ/o8TdVEihPER/LDiJfO8alSjsWcO+OmNotWkwYABpaf
	 Ak+tBoMV88WCw==
Date: Tue, 22 Dec 2026 21:09:29 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [PATCH bpf-next v2 0/2] Normalize probe instructions in xlated dumps
Message-ID: <20261222210905.43708-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 8b9aef1a3881d0acc3f65ce3702d1929868aabd0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This series converts signed probe loads and arena atomics to standard
BPF opcodes before returning translated instructions to userspace. Patch
1 fixes the dump and updates the existing cmpxchg test. Patch 2 adds
signed load tests.

---

v1 -> v2:

    - Combine the signed load and atomic fixes into one patch.
    - Remove probe atomic handling from the disassembler.
    - Update the existing cmpxchg test in the fix patch and drop the
      extra fetch-add test.
    - Add before and after bpftool output to the fix commit message.

v1: https://lore.kernel.org/bpf/DNOFRTY0DANQ.2U5CAKMQS3EGH@gmail.com/

Vinicius Sampaio (2):
  bpf: Normalize probe loads and atomics in xlated dumps
  selftests/bpf: Test xlated dumps of signed probe loads

 kernel/bpf/disasm.c                           | 29 +++++++-------
 kernel/bpf/syscall.c                          | 18 ++++++---
 .../selftests/bpf/progs/verifier_ldsx.c       | 39 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_zext.c       |  2 +-
 4 files changed, 65 insertions(+), 23 deletions(-)

--=20
2.56.1


