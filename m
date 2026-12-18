Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587075;
	b=L7pStJAGsXQrUEBqvBc6FOiwoRufjil2YIf00sPUYarbS8P6muNRvBeSgVdfP1IuhBwH
	 Dx3OIm4PCykuU7QabgWva70ASTylSzHYwCG8uCXmUl5+Ql/l5RUrSfx+Zst5zofuBD7Yc
	 i460kESPdycXPZGsNTK23kcbCzNC9UC99nrYVB5v/Q4cBFZ+FLnCvxO4FbP5zHdUzL8O0
	 bWnMIL8qAaOVEHBE0JzrdiuoTMDgRSK0BlwQDY3VO7jSc7IbfFAPkINTqjvc9QtG7ggGe
	 ETdgaQo5ncBxYWl6cJnqovUh7Lh4JMdlMcnMnl+rILcKCpuuvEmthnNK3SeEmSI3WXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587075;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yC7lW94xFOgDORw58FRhnzpzUHA9rHB06DvAb1DHU4o=;
	b=No00NIltZjMtG+MY759/DVBb4k0l3Up7kn3s/z5gCH1UVEQ7fRrFDopqx4o9Nfz78HS2
	 Zgf1tpkqVU4Hp1xJvsp0ZS2E1Y3O34TJACIXkChbcEDqFwCv75qbTrMDtkF44JcL/5K1U
	 q7w0Pfr6e+WsPcBlmpAe6zNH+Y/RkXlEAiwYAHDPIN6t9KNAncA2joQpfnv70L7ZWEf22
	 gU6AAOLe8MZ/hXlu2frHZUk9BDNWkmgPQb5hhgIpcvS9/m4okhNslLxvtXvWuP9CidRzT
	 fEj4S7BWM8FhO8rHnKzY9D+XH1U4ziylHln0anPUZBzdi+ISVSOpCrFmIWwIx0S0i8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=qqji05u+;
	arc=none smtp.remote-ip=109.224.244.18
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch [109.224.244.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3400606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 09:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3400606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=qqji05u+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797587071; x=1797846271;
	bh=yC7lW94xFOgDORw58FRhnzpzUHA9rHB06DvAb1DHU4o=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=qqji05u+4BCq2HUBGt6iKDLAzGqfczZiES7aprRAUsbVJkIp4OFrk6x98nWwLylrw
	 DkvSPKYx8e7s8Bm6X06AOrK7GfciNFvOizsjk6zesS5W/LuA2ytJfuhlbwqC/mo+6n
	 7WhIzs/u/eBNGpvdr3m+a4e0/cMuFfd+5FfkCTGXEBbniljlrcS4LrnyuDg19w4ziC
	 1z7n8UyUKplcGbbzdwvJDVN4lJbrgGqQhr+t5CGDj7BMyqzJLUS7vTzfhmyZKRnGU3
	 /W+6cUN5eI2+47LvVvzCt0BiWeUOKH2KY04TB2mJREkOPZnQBwfCEWPlFUq0FArXxo
	 2Y2YKj3ErW1UQ==
Date: Fri, 18 Dec 2026 09:44:29 +0000
To: bpf@vger.kernel.org
From: Vinicius Sampaio <vldsampaio@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev, puranjay@kernel.org, john.fastabend@gmail.com, shuah@kernel.org, linux-kselftest@vger.kernel.org, tangyazhou518@outlook.com, shenghaoyuan0928@163.com, Vinicius Sampaio <vldsampaio@pm.me>
Subject: [RFC PATCH bpf-next 0/4] Normalize probe instructions in xlated dumps
Message-ID: <20261218094419.1352408-1-vldsampaio@pm.me>
Feedback-ID: 138063245:user:proton
X-Pm-Message-ID: 68cf18fdd589c41d800fb8f9b0c9d80529a3ca0c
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

bpf_insn_prepare_dump() currently converts BPF_PROBE_MEM and
BPF_PROBE_MEM32 instructions back to BPF_MEM before exposing translated
instructions to userspace through BPF_OBJ_GET_INFO_BY_FD.

However, signed probe loads and probe atomics retain their
kernel-internal access modes.

For signed probe loads, this results in malformed disassembly. For
example, the BPF selftests report:

  3: dx_41
  4: dx_49
  5: dx_51

With this series, the same instructions are displayed as:

  3: r1 =3D *(s32 *)(r0 +0)
  4: r2 =3D *(s16 *)(r0 +0)
  5: r3 =3D *(s8 *)(r0 +0)

Patches 1 and 2 address signed probe loads and add regression coverage.

Patches 3 and 4 extend the same normalization to probe atomics.

Commit 1f3cd9719c40 ("bpf: update disasm.c to print BPF_PROBE_ATOMIC as
atomics") explicitly added support for displaying probe atomics with a
"probe " prefix.

I would particularly appreciate feedback on whether translated dumps
should preserve this distinction for debugging purposes, or normalize
probe atomics consistently with other probe memory accesses.

Should signed probe loads instead be handled directly in the
disassembler, following the precedent established for atomics

Vinicius Sampaio (4):
  bpf: Normalize signed probe loads in xlated dumps
  selftests/bpf: Test xlated dumps of signed probe loads
  bpf: Normalize probe atomics in xlated dumps
  selftests/bpf: Test xlated dumps of probe atomics

 kernel/bpf/syscall.c                          | 12 ++++++
 .../selftests/bpf/progs/verifier_ldsx.c       | 39 +++++++++++++++++++
 .../selftests/bpf/progs/verifier_zext.c       | 23 ++++++++++-
 3 files changed, 73 insertions(+), 1 deletion(-)

--=20
2.56.1


