Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425832;
	b=qodmA//VBsGnj8H91989Z0FDX3RTd2UHYKtaqAoqMJydUeuaIqZgj/JgAVNsw9oRfeUM
	 B5P56LP76fP4a+8JFHEDeuJ59eJWiDcedO2xXjxo8p6iuC3EroonMTrO6xn76lOXYDQWM
	 emYHeg7n5ikgeea/n+RW/kmPjQ8zMLsUZuw39FaMEe4qcJM6Ot4hjL9Ja96T+9AzSEE9p
	 kA2tzawIabkTIhJWFeOAgDF33ItAvEsOmNa+t/+Us+GrWFqdfP2DlE/MRZ6zRVldINDI+
	 5SDdt0KB2p35VaHwojJi8KeOclVaRvTCj/NjtbDphnF6Q/WJL4QqFT91PGB7Y1whS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZP7aMaJCKxd5evXou+dLPmZ+FWNTyz3F4kjeImyjsrg=;
	b=0yKWKZ41Ledd7jQbjmyFmTN2QT8tclxPY5/bn1NFKjj8W95vNQWzamR+loqo+kEvbFnP
	 oaBsUucei8N+kxB98l1ggizuNvDEJL+AkTDq11hrJottwJFfEjn2fYDRM8CEpcsYDMEMj
	 RYjcrx0pt8xICYi31NC3sklcNs+TDlBUJt9fmL0NwADVQi112pCX1BbK+druR5MeUkrmP
	 Tz57X12iuRoASsHnYzsFZ0UTS+daeUrExVyXq9gy1oSqKoltMvwvQQcCg3L97GGOrsXrl
	 6E3/3ORBfVGns8PuVhi9Ef3PoLa7Th91UrVWiM/q5ZIT4mfsdF++NYpfZYQwMGkxDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Juo1lkEm;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF2C606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 23:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF2C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Juo1lkEm
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so1872274eec.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 15:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425831; x=1797030631; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZP7aMaJCKxd5evXou+dLPmZ+FWNTyz3F4kjeImyjsrg=;
        b=Juo1lkEmh/MdWzGtk/IU3GW8Uw+6DUNxIodHImhh+D4TU8Y0n2jr/CznrI1ah2HnJP
         IS4ov6JNC1jaPTY/nxlzqPjoHs1lAAac+k2jZt3ET/jcrUTb+IH9hPd7dZoHcLCjA/p3
         h8Kqh4NtifU1agPXH9peyijVYoBqaGirJdSDPCnqIB5jj5Z4XkoRE2VvnICzlAHLLmzm
         rZFHGq+aOkcMyCSKMNh9uv339xvmUEBA/vfAguX8TsxGa9PSHovp/f5DjLmAWs+jv9U5
         702RH8GTtJBb02LROHQeBe3gQwoU3vaWgXE/g/c8wv0AjIGR8RKnuZpTP8Ohmg0m9S8a
         Ircg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425831; x=1797030631;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZP7aMaJCKxd5evXou+dLPmZ+FWNTyz3F4kjeImyjsrg=;
        b=f8mfWqOvLFnKFMHpnBlaElIXJ7mIw8VKIlVN+F3i2+wEacjXUuICOd06Q4xzlLxBpG
         MoVLyHfnpFfUGSyTtNy8il7WP2WJpjfA+FQdfzNAnb+7Nd4JGs+Ikq5u/cVURlC+JnmF
         w9sryGxuG6QDmTkmej1aKoOo8mo1AUjAxCl6gewTyYLDeywAbwcCp4zk+CQ4kQYDbZne
         5b8AvLR31J63oDAPpk8waJ9pjgJT8z1ghzUNcg3rnQX3Sa93/ArWKqaHUsEOojzaMOHK
         lYxoQW8jVx6eOrAqwOYX/HQhlvcj0vP4Le1tGsijxA9j9nMXyldVMFx4GXZbTxndVBFM
         ZalQ==
X-Forwarded-Encrypted: i=1; AL+hErGhHafWOqyk83QoMsUaJ1VTciLxIh442idTTS9GcmByWWIRvU6sTs5WofYkVa6WvsU85TBEgPDSdZ/kAdbq97o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRdcz2aMPOGUkrK9sVJOEEB/QH9BGwkLnbSvBUl6qwwITSR0NC
	t3AJyBD0gLcCUeal7cs6NhtgwRDnGqAkqNwdAlks68yZ9LiQFZtW819Hq5oaxOC0OpmpzF5GeJO
	kiZgwAW18OCfv2x2eW4lxuZnQ2w==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr3140504eec.13.1796425830959;
 Fri, 04 Dec 2026 15:10:30 -0800 (PST)
Date: Fri,  4 Dec 2026 23:10:24 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204231030.3815575-1-almasrymina@google.com>
Subject: [PATCH net-next v5 0/6] net: devmem: support leased RX and TX queues
 on netdev unregister
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"

Support leased RX and TX devmem bindings when either the virtual device
(e.g. netkit) or the physical backing net_device is unregistered, using a
single-device design that resolves leased RX queues to their physical
device and physical RX queue indices at bind-rx time:

1. Introduce netdev_lock_if_alive() and guard leased-queue operations
   (netdev_queue_get_dma_dev(), netif_mp_open_rxq(),
   netdev_nl_bind_tx_doit(), and __netif_mp_close_rxq()) against a
   physical backing device that has entered unregistration.
2. Fold net_devmem_lookup_dmabuf() into net_devmem_get_binding() so the
   xarray lookup, validation, device check, and reference acquisition
   run under a single rcu_read_lock() section.
3. Resolve leased RX queues to phys_dev and phys_rxq indices once at
   bind-rx time while holding netdev_lock(virt_dev) ->
   netdev_lock(phys_dev) continuously across DMA lookup, dmabuf mapping,
   and queue opens, storing phys_dev in binding->dev and phys_rxq in
   binding->bound_rxqs and clearing rxq->mp_params centrally in
   __netif_mp_uninstall_rxq().
4. Update net_devmem_dev_unregister() to synchronize with in-flight TX
   net_devmem_get_binding() lookups via a single synchronize_net() and
   unmap all remaining bindings with binding->dev == dev (including live
   RX bindings whose close failed) while preserving TX binding->vdev
   behaviour on virtual device unregister.
5. Propagate a bool busy flag through memory_provider_ops->uninstall()
   into binding->rxq_busy so devmem defers DMA unmapping whenever any
   queue close fails.
6. Add kselftests in nl_netdev.py covering leased RX validation, RX
   virtual-first / physical-first / netns unregistration, and TX
   virtual-first / physical-first unregistration.

These issues were discovered during code review (including Sashiko) of
the earlier non-leased devmem unregister series and subsequent mailing
list review, and confirmed by code inspection (not observed in production
or tested on real hardware). Verified with netdevsim and netkit selftests
in nl_netdev.py and nk_qlease.py.

v5:
- Rebase onto latest net-next/main.
- Drop v4's dual-device bind_dev/map_dev split in favour of resolving
  leased RX queues to phys_dev and phys_rxq at bind-rx time while holding
  netdev_lock(virt_dev) -> netdev_lock(phys_dev) continuously (Willem).
- Replace netif_lease_valid() with netdev_lock_if_alive() and guard
  netdev_queue_get_dma_dev(), netif_mp_open_rxq(), and
  netdev_nl_bind_tx_doit() (Paolo).
- Clear rxq->mp_params centrally in __netif_mp_uninstall_rxq() and
  propagate a bool busy flag from netif_rxq_cleanup_unlease() through
  memory_provider_ops->uninstall() so devmem defers DMA unmapping on
  busy queue close failures while still unmapping on phys_dev unregister
  or binding free.
- Preserve TX binding behaviour when the virtual device unregisters
  (clearing binding->vdev without tearing down the underlying physical TX
  mapping) (Paolo).
- Expand nl_netdev.py selftests with negative leased-queue validation,
  netkit netns exit teardown, and TX virtual-first retention checks.
- v4: https://lore.kernel.org/netdev/20261120045918.1239746-1-almasrymina@google.com/

v4:
- Rebase onto latest net-next/main.
- Fold net_devmem_lookup_dmabuf() into net_devmem_get_binding() under a
  single rcu_read_lock() (deferring net_devmem_dmabuf_binding_get()
  until after all checks pass) and update net_devmem_dev_unregister() to
  use a two-pass loop with a single synchronize_net() after clearing
  NET_DEVMEM_BINDING_LIVE and before unmapping bindings with
  map_dev == dev (Paolo).
- Document issue discovery, validation, and testing in commit messages
  and the cover letter (netdev-bot+sinfo).
- v3: https://lore.kernel.org/netdev/20261115022607.348112-1-almasrymina@google.com/

v3:
- Rebase onto latest net-next/main.
- Add netif_lease_valid() helper and keep lease validity checks in the
  lease-aware callers (netif_mp_open_rxq(), netif_mp_close_rxq(),
  netif_rxq_cleanup_unlease(), and net_devmem_bind_dmabuf()) rather than
  inside __netif_mp_open_rxq() / __netif_mp_close_rxq(), and document why
  mp_params is cleared directly when !netif_lease_valid(dev) (Stanislav,
  Sashiko).
- Guard the bound_rxqs loop in net_devmem_unbind_dmabuf() with
  if (binding->bind_dev), keep the !netif_is_queue_leasee(dev) guard in
  net_devmem_dev_unregister() in patch 4/6 until patch 5/6 resolves
  binding->map_dev to the physical device so the series is bisectable at
  every commit, and document the use-after-free in dma_unmap_sg_attrs() on
  physical netdev teardown in patch 5/6 (Sashiko).
- In nl_netdev.py, verify dmabuf and lease on the physical queue after
  binding, skip when queue_create returns EOPNOTSUPP, probe the physical
  device on EOPNOTSUPP so a broken lease lookup is not masked as SKIP, and
  clean up nk_ifname between loop iterations (Sashiko).
- v2: https://lore.kernel.org/netdev/20261108055809.2122934-1-almasrymina@google.com/

v2:
- Split patch 3/4 from v1 into 3 smaller commits (patches 3/6..5/6).
- Clear rxq->mp_params and return 0 in __netif_mp_close_rxq() whenever
  dev is already unregistering, avoiding queue reconfiguration on an
  already-shut-down map_dev during cascaded lease teardown (Sashiko).
- Drop unnecessary xa_erase() in net_devmem_unbind_dmabuf() and use a
  local map_dev variable in net_devmem_get_binding() (Stanislav).
- Restore ASSERT_EXCLUSIVE_WRITER(binding->bind_dev) in
  mp_dmabuf_devmem_uninstall(), drop redundant bind_dev->reg_state check
  in net_devmem_bind_dmabuf(), and expand commit message rationale
  (Dragos, Stanislav).
- v1: https://lore.kernel.org/netdev/20261103232659.1340283-1-almasrymina@google.com/

Mina Almasry (6):
  net: guard leased queue ops against physical netdev unregister
  net: devmem: fold net_devmem_lookup_dmabuf() into
    net_devmem_get_binding()
  net: devmem: resolve leased RX queues to physical device on bind
  net: devmem: synchronize and unmap all device bindings on unregister
  net: propagate busy status on memory provider uninstall
  selftests: net: add leased devmem RX and TX netdev unregister tests

 include/net/netdev_lock.h                |   9 +
 include/net/page_pool/memory_provider.h  |   7 +-
 io_uring/zcrx.c                          |   7 +-
 net/core/dev.c                           |   2 +-
 net/core/dev.h                           |  13 +-
 net/core/devmem.c                        | 114 ++++++------
 net/core/devmem.h                        |  12 +-
 net/core/netdev-genl.c                   | 144 +++++++++++++--
 net/core/netdev_queues.c                 |   7 +-
 net/core/netdev_rx_queue.c               |  60 +++---
 tools/testing/selftests/net/nl_netdev.py | 223 ++++++++++++++++++++++-
 11 files changed, 477 insertions(+), 121 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
-- 
2.56.1.915.g69d5ec7298-goog

