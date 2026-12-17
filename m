Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498448;
	b=SRlDrfzb6GcL9EZFj3AJ9CPFn+XgJfrrgg5sit1VZAMiBPVpVONFEgsNiAFxr5Pkvvln
	 /UaKpR6jDSCGIEmCuQfOUZeWzTRtlNDaOCIPJ34hJ61eFdNBvL6KwDRDIvW0iVR+4vRnW
	 3Ipaagy6/JXClmgEleXjJtHJuaUqkMzwqveEUIt19b6JnCA6pdB5rRB/KsWF7IaKjFPY6
	 zMC5KxiUhgrClD8NvALBaqidCv4FGI7jSfRRBWLgW+xQqJERnvg1NzzG+IG/Jghdo1FKw
	 MPuzTQQ/SM+C1HHegqhv4eioYEvnxzV4hpWDshoabcCN4yB1HT6Bcj16StP1DyE2E9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498448;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DkdNAvf7GjhXs5BnYmpF3gi3Opo99cLOJ2gxZR2AjNk=;
	b=ugAusxGj83fO5xCeIMMAxHbx8YLExVNdnmlN540uOgqT5dIy127DPDXoXHqLsFfhmM/t
	 ND8M4hh4+H/U5YuIhRrV+k8wZhOqk5QbI/9xq+8piJyrV/cba/3j0TtBuzSZcDyRUau41
	 hJRvIh0c9sptZy8irZoArxgbVckYPPXOt3EyK1gHUV4rftIx/pBLw9bM6MXrF77hc/UUu
	 iYqfKOTLhkwsLLx5XYSwWZTQCmq6vdqKT3erw4BWHDWM0VVoWBy51hJu2a8BhvgpB2S4Z
	 X0Fdr7StCozePYxXjqNh8fyMekPWrCGR/GCtHbPAOLNes7eu+1pOw5k1SKQCEHyDgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C63V4IlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD5A606A33E;
	Thu, 17 Dec 2026 09:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C63V4IlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA551F01564;
	Thu, 17 Dec 2026 09:07:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498448;
	bh=DkdNAvf7GjhXs5BnYmpF3gi3Opo99cLOJ2gxZR2AjNk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C63V4IlBRU0ynSsRgVvuYgip+CqyKA0Jc5+3Rhb0ZKonCDsD2K1w6qMsUDlvFfiDk
	 cn/RnctVbiu6FJgOX5jfDpz3PjDH0nTtJO4VWpiEmTGujcJr68mkcna3tQac0GnWw0
	 QvVhgYI6vM874khlg0XGiMdHtidJsHR/ovqqORLY7NHZem6FWGTH5tRd5fS6x5LLtP
	 eveKklnXohKIf9bYiYYJsndylHRlaD7FHSgSYoCI73EOn2i5tlJTaT0d9ezRYBYZ0f
	 rO6tvTH9iVXyW136PEMWTU/tRu84We/s+dQZPFwlYvstukqeXWAGPb1dQXe7L4arIB
	 geMusr8lskP5g==
Subject: Re: [PATCH net-next 2/3] selftests: bonding: test recovery updelay
 for all bonding modes
From: netdev-bot+sashiko@kernel.org
To: hangbin.liu@linux.dev
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, willemb@google.com, pabeni@redhat.com,
 jon.toppins+linux@gmail.com, shuah@kernel.org, jay.vosburgh@canonical.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Thu, 17 Dec 2026 09:07:27 +0000
Message-ID: <179749844732.3147.2525524722880380414@kernel.org>
In-Reply-To: <20261215-bond_balance_rr-v1-2-9a19f8aedac3@kylinos.cn>
References: <20261215-bond_balance_rr-v1-2-9a19f8aedac3@kylinos.cn>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit author is "Hangbin Liu <hangbin.liu@linux.dev>", but
  the only Signed-off-by is "Hangbin Liu <liuhangbin@kylinos.cn>".

--

selftests: bonding: test recovery updelay for all bonding modes

This commit merges mode-1-recovery-updelay.sh and
mode-2-recovery-updelay.sh into a single recovery-updelay.sh. The new
script loops over all bonding modes (0-6) with the same set of updelay
values, since bonding.rst section 13.1 applies to every mode.

> Author: Hangbin Liu <hangbin.liu@linux.dev>
> [ ... ]
>     Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>

[Severity: Low]
This isn't a bug, but the author address and the Signed-off-by address
don't match. The author is:

  Hangbin Liu <hangbin.liu@linux.dev>

The only sign-off is:

  Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>

checkpatch.pl reports this as FROM_SIGN_OFF_MISMATCH. The DCO process in
Documentation/process/submitting-patches.rst expects a Signed-off-by
that uses the author's address.

The commit before this one, "bonding: use curr_active_slave for ignore
updelay if available", and the commit after it, "selftests: bonding: add
tests to verify updelay is honored", have the same mismatch.

Could the series be resent with a matching From: and Signed-off-by, or
with an extra Signed-off-by for the linux.dev address?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-bond_balance_rr-v1-0-9a19f8aedac3%40kylinos.cn
