Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200031;
	b=juukN+brYojIKcVJqXBSqWWmuOeSAyg3n4WrQcdscp/WJq3fonzPE066XOGJlRqTuOxR
	 R4HWqM5p4m8v5c2hQ+JOzQS6pY/ucUn03zN/yCGniRsVPBqvXT1rhcoa6ZVB7XAYiQ1jg
	 hIJ/D+yrJwd9Vlt+mi7N1eMJ4cLjMKyYw0D4W1pEvYZHgH9aAFAWysLNiIuiqv8PIIEo8
	 2DTnwtOYfQAn9zuybf/qZ92LcoUjz6x7LGN6KIwRBXtkSjb4ya1QSy5CqbQsJumhtT5O8
	 2ZPNthlRZvrUUB7DBa0A8kuPl8HxFs7kjUyDA1MZB52BK0nnhv8qsuMEHG6eErAzw8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Z82tQfw6nIva7LoMdWFkoRmacPH1V5CTyui6j/lz7s8=;
	b=22TaFj3Hc7haVDtdqHrc6c7SmTRlsTyhtpPZxMHy9W3JtBmeYA7eODQvH6WXwBrx1y6k
	 iwo+4cS59QypK6dhzxVEABLNZFnCpwbY9L6evAbaz8qKz740TXJCvzHU8a0t+T4bO8DFY
	 DJg8pXJ0yP/kwSMUVq0EHmYOSdCFEgn6zDgdxE48U3AGXkgpu/pI03kKfSNfW88pk4JNz
	 OVlI7loxjRamCcKUZyaZ/B2av4q1Cr8BXYAxKdevmSrcLnyhTUS+JIyR8Xw7B9KCyR6oy
	 v7CdyB4qxLF4XmZ0IL/ukNuJksOXZqmzx3/rglfu8KCRWmfXIPvzyjW12WnopPcQzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoNg3ZUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D68606A31A;
	Wed,  2 Dec 2026 08:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoNg3ZUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF7C1F000C1;
	Wed,  2 Dec 2026 08:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796200031;
	bh=Z82tQfw6nIva7LoMdWFkoRmacPH1V5CTyui6j/lz7s8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eoNg3ZUWEwU2IU1tqQNN9jmMGJI3bfINyksymOZBi+qPmft4hgcvEyiVneXoPzSjh
	 xhc6oYZ+/RIh6JuelH6uwk7WrlguKYzrbohmnttTo+ulsdfMO4VD+XKYr8DgFXAwHd
	 YQQPSEV91O5B0YK3/D+ofn2ZN2AeRNnh/NGnFhl5F18JY55zE0NLbWrXRbOJGFQJjU
	 TBgQ10VjYLbXZwJuiMCi6Aoc8ssJbxr6hVvShY5+3GLpa3pmr1kVAhjPGnSJ3xhL3l
	 7QWomc5YcS8WpN14P3poJ6Uk5fevy8GgWt+ltFZ9ljgrihZtdbF9So8ryZrhuelfTs
	 z4kgUaIhuo5rA==
From: Christian Brauner <brauner@kernel.org>
To: Shuah Khan <shuah@kernel.org>,
	Ezra George <georgeezra017@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests: pidfd: declare pidfd_poll_test TAP plan
Date: Wed,  2 Dec 2026 09:26:32 +0100
Message-ID: <20261202-einwickeln-ankunft-anteil-277696cb4c7d@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123150127.635412-1-georgeezra017@gmail.com>
References: <20261123150127.635412-1-georgeezra017@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=openpgp-sha256; l=1224; i=brauner@kernel.org; h=from:subject:message-id; bh=PycmKbcXP3LHIMJEpm/IC8qbhoFI2BtsGTWo4IaY7so=; b=owGbwMvMwCU28Zj0gdSKO4sYT6slMWTzXwuvOPxK/7vA3pDjAV/Xb1H90OeVsuK+0e5K4U/XG q6fv9ia3lHKwiDGxSArpsji0G4SLrecp2KzUaYGzBxWJpAhDFycAjARexGGfxpa3oF6bqfdjHqD b8twxZwK/F13Zh7XzbnT3KOeGOwUFmBkeLVniqbG++XsUw3tlx1U3Pb7sFeFjva/N+Ls+2MOqG2 rYAQA
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Mon, 23 Nov 2026 16:01:27 +0100, Ezra George wrote:
> pidfd_poll_test.c uses the low-level kselftest.h helpers, but does not
> call ksft_print_header() or ksft_set_plan(1) before reporting its result.
> 
> This produces incomplete TAP output and a plan mismatch:
> 
>   # Planned tests != run tests (0 != 1)
> 
> [...]

I picked this up. If you're up for it, you can convert the selftests to the
kselftest harness framework.

---

Applied to the vfs-7.5.pidfd branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.pidfd branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.pidfd

[1/1] selftests: pidfd: declare pidfd_poll_test TAP plan
      https://git.kernel.org/vfs/vfs/c/b6d5c8e3317f
