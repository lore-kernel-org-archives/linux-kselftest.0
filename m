Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651681;
	b=rvMPS6CN+daqc338BWPRqyqyPkYMv9tGBRPow+DTk7juRn/ZkU8q6Sgq2GxNZBWOkBLA
	 bxunikFebQTE5YP30cXz/UnWVOdJdvQ38/HmdOnuY+fsQFeuCjt7+zfw/qcMcHezLikea
	 Hh7Fk1sYaaEQ0C6+8BPbsZDIs8tZY1kU95oVRbmCRPYkMYP0BenPQAevZV4GlNDxaPXYE
	 X7MDPpfGIjG82+2+OYNpCR+Bh0FWkSsT/y1QnB8D9OdiJegJZDM2b3ejfTokB+zIxxp1R
	 iEHSzQVL3wztcTG/alJ/WmA/4bqIjbLuk0a06JQBQTmsELApxffG4x9lYBoHqJcRHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
	b=Wf5gAtwcStth4EFZv+og7XUHZrmksqtWSwvEH/m/cz3KN5vjHtzHOrXkotdrkQ099G8j
	 ceRhQjuhu87og4YbQky2kx4Nw+Nq6ZOMBASJJ0/omp/Scg8HX5bg0LGTRbM8lCLjPPMnP
	 kilTmCW5wyu9cW80of+6eQhfUiquIBH8KVXw6Gc4HKWNgiw5v68mrTfn6+CnS8ROC3dzp
	 iKqfBPiXFzakEtuzn5xf2XqnyUSsGhiZRls/PiUjXQrjEi2gxfNbW+DaMiUToJUxvCbMC
	 gpr1LMZYAQqm8doiE5U8CWENMTYPbu0QC27uY5DATGfaVVnqSDwPg1FPMWuqFX2tbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0EE606A685
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 17:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0EE606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso3149307a91.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651680; x=1799256480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=zOAlBrZ4TVub+KY5rL+9jcJklKciVac36kWcjb8sX5Xoetl7TAS7LjZI/QddJLt31k
         RbR8auZTpCQhJCscQMsVsQdmFPfjtjN1v2tscK3UJ8ju9yWamtNceE9cIsOWU+/Jf4Tw
         +s7DDvNEIR9kpHe0sRHRcl591zcp8hGnkeX7k2vyXX8BX4pYyj+XUulCv84HWELW5673
         pjMaQk+T71YRNEPMi8aA7WV1dNH6E/5HmYNSH999jjF+PVvJU2C9XhNx7XQk+0IR3hLD
         flkJah3oY/+3OKs6xGbc90+Nv8NuhiiSBj5ZfqzFvhEH5zM7zepjbQSeAxas34norBok
         wtew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651680; x=1799256480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=ulA8cWrkZWT/Qye4fy6Pp9W7F9nfWrWVRO/Bc+7PZpxX7wpko/Y3SEGKWt93BVMLHP
         ZWjPYeKj88K1Cpz+TlliHIU7fJtsFgzTwuv8XGMhKqkmp3JqjMczK/I2z0XixR5sP51O
         J02NGAAuRcr/wDtImH0ntVQQntDA8Y7ndySjHxA6OISDGOoFzm25omPEYdKB7URl82aA
         SBAon0W3BkUFvNmR03pNgEgr98itPklILeFvOYy0D2Fv6PTrlWpeisrGlvaMHId0dmOd
         Qvx3nAPZC2VzzpyDaDE/u2bFChIlfpTZWZ8M4o9SS8J7gaKKMd/8IKIasTdJW3k5yLf/
         ly8Q==
X-Forwarded-Encrypted: i=1; AL+hErH0dNfGpgzPPHKhwoVXiIkw6JAC9Lxg/Qsa1GJ031b6HP/kBOavMXthVzGNQGtP+DYh0UyMgye/b801vVm0s4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYywc39pLbN+f/fheUXx1HkNdViZl8Blm488dg8h9U3LPoDKto
	/OXNbeX1Ocjh9mn7Ls/mIuCOAGxUn6H/IPOGXsLwhWQ3nkZqVzjMYLcB
X-Gm-Gg: AZFdTZeeo1Wwfn2Ok2wyLRxBYvq3n9TADFhXaV+kAPCI97BEs9/eq6sqDIJddWiofqx
	8wAIi/Aq5dMZTq7RG5gDm/GhWatvFJQ0fi4ZAx1EnipPAgHRithIZMvDUTRvp4JLq9jxbe6jOSx
	xGzQEcQMwa54D8TrLO8QAGLXtLKn8uGxXl92wtXdwVaYp9WyBHqUuhmfrtTdi1CVOwmCuqr1dOe
	med/CwEHeX0VJRi0lPHxnqTZW6Gyb8NcRERY8UdPVKzAVWo95MUQ86POVhaFoefvNNELZSv8qNQ
	ahgHFWKTmQpt7uFAqZQQmEcCmffszTFC0fIIYcSTzifkJxFRdYyNXJqDEj0S+TYF1vfDsphpuiD
	9a34tmW+YTBMPmZUHgoDyE8t12P/oaecIAMik691dWDBOeDxBpari9WjCJYh74X1EF5IwJQ/DUq
	fhb0tlXcyUpYt+5Em06KNVpk3XypyCzaohaJfk6UY78p9jpw49nYhynUlk9hu+bUbcubPvOncT0
	D6e/VmSLcD43XTUBqmlxiynBkIsuYpxPxQQMtsjnSV/jS9V7cEi4H8vEctMd9Si7CbgUEiIi2qK
	NuqxKYys+YN1nF+q0bWmg0Bu/6MvI0KPmlUQF8LTQU+6kUqTQfaB
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr21447991a91.57.1798651680245;
        Wed, 30 Dec 2026 09:28:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:59 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net v2 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Wed, 30 Dec 2026 17:27:50 +0000
Message-ID: <20261230172752.26618-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If a peer restarts an association in SHUTDOWN-RECEIVED state after the
socket has been closed, it goes back to ESTABLISHED: the peer is
connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

Patch 1 does the same for SHUTDOWN-RECEIVED, patch 2 adds tests for it.

Found in a long test sending SCTP traffic between netns, which ended
with this message:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

Tested with virtme-ng, KASAN and lockdep enabled: 3 of the 5 new tests
fail without patch 1, all pass with it. sctp_ifwdtsn.sh, sctp_vrf.sh and
the functional tests of lksctp-tools pass as before.

v2:
- patch 1: only check sk_shutdown on TCP-style sockets, shutdown() on a
  one-to-many socket can set it without shutting anything down (Sashiko)
- patch 2: test one-to-many sockets too, check the state of the
  association, and don't take every error for a shutdown (Sashiko)
- rebased on current net

v1: https://lore.kernel.org/netdev/20261227172253.4105668-1-w453y.me@gmail.com/

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |   8 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 244 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh | 100 ++++++++
 5 files changed, 353 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

