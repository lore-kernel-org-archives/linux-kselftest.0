Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785396;
	b=ds3HDzfdL9s/4FSUIB2zdGxkiVO4gpsqu27c7j/iKwdrik1bX8n8ShfMLmqRe7DwuEEr
	 EolLk7upd0S4e8R3az1eLUayXPeIoDeIWo9WrIpOka0u1yb70DwlNt/qyiJYREOJXZKaU
	 9pmReC9Po7MvvYO4LsSi79pIXVkHCmoqMErVnwHtBZXJf7eoHKFi8hzafMJXY2t9AJl32
	 CLTm4QF+qouFewMqTou3ICoDWACB5kvbQrg9VrHjt3aP8pQqCpdnTOLbjsHInOMk1/c1N
	 yxW0zmlCqdJIiMAwKfTqpsIfqDmalg+5xn+2KLROPl6FLfrhEEDVhsh4VTCKCsNzH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XDqr9JQn0Jww8wFs+Z0Aic8k7ZY2baosu3Gbwk0sKl0=;
	b=odVnnOvdRoDI+BooUnb1bfjJ7xPLqSjdsH9pJyBgSy8PK7ERUAbHhXrUlO00QdBg7bcL
	 JpbLcBgA7CSMjUdkUU7ssUeATQ0+UDFiIP40tcEb8cMTJJ3fcQwULjYfFFL0aU8tCnQ08
	 BYfitnC8H0gSoOmL8VUDFtMtKXBROlGhnnlKQFKEivA+8IvMEb87wpLFwVpMViT96fAjR
	 AZKUwWZMnzXvVjoOIakVYtzzNEt0oQ2WzukUzxfVQYFiLg6M+vlqQK1JMpWV+Cn2zKGDy
	 BPE9FJ8ms+Mxp10p+/CnrWbDCDjW/4ELkkidPgdflQdmOAb3sStYOc85n0DtbIgErMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fEUjxbnK;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDC1606A320
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDC1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fEUjxbnK
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cde84cb8803so139289a12.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 19:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796785395; x=1797390195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XDqr9JQn0Jww8wFs+Z0Aic8k7ZY2baosu3Gbwk0sKl0=;
        b=fEUjxbnKGqZ+L2DcyvOffp0Se4DkqLje659LxI7AHKDILxDmbZa27f7kxlBdfwGhgx
         4TzKgJuq2vv/aZptb11YZp+l3vyUeFqM4SCKhIBBx7AL/UL2+UWIjkRNLCYN44eARwpY
         bR4EGWzn4L76tYCuBP6MWGJyby1bxXXNoTQf7hZ7F1ilPB2HXxytIzkY4pt31NLvv8Z1
         XhWsNsGVXLuen07BSCD83dsjjC3HFllnpr/jQkAHfHNktos6rQgSMREF+1/Qgl0oyUvw
         0dUptiInv1wg1u1+Jq59/zfikTyGh+alsF5BK3Z35wSPXlF0fC8Ief9Vw3y9SZysCTv9
         cnEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785395; x=1797390195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XDqr9JQn0Jww8wFs+Z0Aic8k7ZY2baosu3Gbwk0sKl0=;
        b=oSVnvIbjr3OkC7vNW3BVjpzNUjOtFt7rIy8VqEh3FZXvIKe/jf59oajEWgt8PWUYWg
         AIKM0XZ7evvqUMnoJpAJ1HgfEZhSIfXK5TNxY/xDUrpbuEl/DPRYpLwmxEOYzaXx5+FL
         rzuJiLujxItzBf+V7x280RLns0I0Hg64yoaWQElo033APHsbsezitWHO2/CAip9lVnI4
         6AoAEuol0DcunKDIXu+8ZIKal0E8DrK6rZJQrrXqdpEteqSnLCXKAyfUYYMjO9tYq5G4
         8Ytgci2nl6xYld9O+96anTJhLMoXpk4EQ8tSnFseIqeF8oOsPd2VaBdJS6hI46dbj/gi
         dWjg==
X-Forwarded-Encrypted: i=1; AL+hErFemZqXb6EhYETF6qAbb7O+Wi1JlJ/YAglIhVSJHKNxfeFN1AbLtBMDd3MvGdSJC+kQZywt9XMiuAhDU5Oe6lE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWCxWB5FvM5UrzPArmBnZlnhhMZsXYPwldVHt2Bkmle8TdYCaX
	ZqkKINlkqkOsxE0P2+BOjHJsILeivakr2G2IwQBsIcspuunOkS6IjKQH/yrnGH6BKw2zBQh+zHZ
	xTPulB0NwNxwgxiUcj+drgbuY2U8VvcRs60ilIIU6U9XYGFdXAtMr
X-Gm-Gg: AZFdTZdJLSm6yJSiEYg9FB6OH3xoEOgJW8FkPoGMlWcwscP4PBpV7NtGsoXsk10BD+k
	st2po1ZxqKTJA+XG0o51u8zmECVYDpic1QyPYrKpZgfKPF4gaOi3CY4WLiJnnxNCqMpgY+F67aP
	weS9Hs+SkUp6K7s+o/akexcn9fA0FsLbLWtN2duMYZgVJ7Ni+onEgKhfRH4Fj2D527MQLiawJF4
	5CjR2zwIb8aYVJN15zRzUezOoYaAu1apCLV4Bz3hoUSlo3NHwOKoHMOoU26yIJiZ8Pn3MJfGCOF
	TYtSxdJVJFRS2/6ZOGlW/+QUnAlJFIkDSby7Oy03P4+B0VFxv0zVessrcDFNjzanUILh4BGqazG
	uCwkBrCbsDKdMb6JMe6s=
X-Received: by 2002:a17:90b:5383:b0:3b3:af45:6a6b with SMTP id 98e67ed59e1d1-3b86f0efc86mr1853833a91.3.1796785394879;
        Tue, 08 Dec 2026 19:03:14 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b87147d00bsm327145a91.1.2026.12.08.19.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:03:14 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [10.17.2.234])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 16D3240117;
	Tue,  8 Dec 2026 20:03:14 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id 104B0DCE148; Tue,  8 Dec 2026 20:03:14 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	John Fastabend <john.fastabend@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Joe Damato <joe@dama.to>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Rishikesh Jethwani <rjethwani@purestorage.com>
Subject: [PATCH net v4 0/7] tls: device: don't put offload plaintext on the wire
Date: Tue,  8 Dec 2026 20:01:10 -0700
Message-ID: <20261209030310.1207320-1-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On TX, skb->decrypted marks data that still needs device crypto.
Patches 1-2 fix two paths that can expose plaintext:

  1. Make kTLS software fallback encrypt only marked skbs and clear the
     mark on its output. A second pass at a bond slave then leaves the
     ciphertext alone.
  2. Require the mark for NIC TLS offload so the NIC does not encrypt
     fallback output from an upper device a second time.

A third path, IP fragmentation of marked skbs, is fixed in net by
commit 7a4b2f431908 ("net: don't fragment decrypted skbs"). Patch 1
depends on it: without it, fragments of offload plaintext can reach
the fallback unmarked.

Patch 3 removes the fallback bypass that patch 1 makes unreachable, so
the dead code does not stay in net. Patches 4-7 add the regression tests
and the helpers they need, and patch 6 documents in the README the
dedicated port its bond tests need. The tests use the bond and macvlan
options added to drivers/net/hw/config.

We found the bond issue by manual inspection. Sashiko raised the
upper-device case during review, and we confirmed it by inspecting the
TX path.

On two mlx5 hosts with TLS 1.2 AES-GCM-128, the bond-bounce and macvlan
tests returned mismatched echoes before the fixes and passed with the
series. Plaintext exposure is inferred from the code, not a wire
capture. PSP and other drivers were checked by inspection only.

Backport 7a4b2f431908 and patches 1-2 together, in order; patch 3 is
cleanup only. Patch 1 needs fc6d80eb5044, already in 5.10.y, 5.15.y
and 6.1.y. Patch 2 relies on patch 1 clearing the mark on fallback
output, so do not split them. Before v6.10, check skb->decrypted under
CONFIG_TLS_DEVICE. Before v6.5, the TLS offload helper takes a socket,
so patch 2 must check the skb at its callers.

Changes in v4:
- Rebase on net and drop v3 patches 1 and 9. The fragmentation fix
  (7a4b2f431908) is now in net; patch 1 lists it as a stable
  prerequisite.
- Document which skbs bypass NIC TLS offload after patch 2.
- Keep ordinary background commands in the runner's process group so
  they still receive its signals. Give the bond link-up worker its own
  group so the test can stop it and its child on timeout or interruption.
- Require a dedicated port for the bond tests. Restore the configured
  addresses and check peer reachability from each one instead of
  replaying host routes.
- Cap the client's RTO only for the in-flight bounce. Skip that case if
  TCP_RTO_MAX_MS is unavailable.

Changes in v3:
- Add patch 1: IP fragmentation can strip the mark before TX
  validation, so patch 2 needs it, also in stable.
- Patch 2 (v2 1/3): code unchanged apart from comments. Say how the
  bug was found, and correct the stable prerequisite to 5.10.x.
- Add patch 3: the NIC re-encrypting fallback output from an upper
  device (Sashiko).
- Add patch 4: remove the start marker bypass that patch 2 makes
  unreachable.
- Replace v2 2/3 with patches 5 and 6: kill the whole process group
  of a command that times out or fails to report ready, not only the
  direct child (Sashiko), and add the bkg() timeout as its own patch.
- Patch 7 (v2 3/3): wait for slave and bond carrier and for the peer
  after a bounce (Sashiko); check IPv4 before building the bond
  (Sashiko); fix the -T help text (Sashiko); verify that the NIC's
  routes come back on cleanup; run the bond tests last.
- Add patches 8 and 9: tests for the upper device reroute and the
  fragmentation fixes.
- Add this cover letter.

v2: https://lore.kernel.org/netdev/20261119191341.4089157-1-rjethwani@purestorage.com/
v3: https://lore.kernel.org/netdev/20261204235642.36653-1-rjethwani@purestorage.com/

Rishikesh Jethwani (7):
  tls: device: keep tls_sw_fallback() from encrypting its own output
  tls: device: don't let the NIC encrypt fallback output again
  tls: device: remove the dead start marker bypass in TX fallback
  selftests: net: py: reap commands that fail to report ready
  selftests: net: py: add a timeout argument to bkg()
  selftests: net: add TLS offload over bond tests
  selftests: net: test TLS fallback after rerouting to an upper device

 Documentation/networking/tls-offload.rst      |   4 +
 include/net/tls.h                             |   3 +-
 net/tls/tls_device.c                          |   4 +-
 net/tls/tls_device_fallback.c                 |  35 +-
 .../testing/selftests/drivers/net/README.rst  |  23 +
 tools/testing/selftests/drivers/net/hw/config |   2 +
 .../selftests/drivers/net/hw/tls_hw_offload.c | 105 ++-
 .../drivers/net/hw/tls_hw_offload.py          | 749 +++++++++++++++++-
 tools/testing/selftests/net/lib/py/utils.py   |  82 +-
 9 files changed, 965 insertions(+), 42 deletions(-)

-- 
2.50.1

