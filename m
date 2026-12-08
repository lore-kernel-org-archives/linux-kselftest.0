Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773411;
	b=Z6m03U5q0c5xP5O3s0MRd8r2NXYyvMdwXCxPVLbXgX3bb3OSkdPZQhLuoohbWjomTd1+
	 6udmja5O0h55HSlC+34cZ7v2x8binAZoeDDOhPL6SEqkSRuiusLOVq5oGoadGuxNTCm22
	 dIBbZGGGtVpX/dyUjYMXOl7APm6kEycCuLfYQRcWbFMd20+D8eOC+hrswlnJIV/2JnWC5
	 NfN0MR4XJihKvDH1icn8on5FaOHGWFiBJQsI4mfT1pwlVqXi79XszgMSbKvC7OsKFLkox
	 Gqq0OALKJz7vn3w3ED2pG2ACJ6+LIJ2rW8lHzej2ABXkeuS2kY6QniWum3PlyFyAqOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
	b=20G5d1TXPlu1mKWwQkAWTmsYiO9/nfceyVHV3d9t6Dmuue01NCu/HeO3vhZWKUROxKw2
	 mcnIXFDMAEdTgoKJ5g4MY/F5J4so572rT6lfDBXTxf8gW9/kB57tT9kCYPfLXTnTiX3Bc
	 Z6aGFIvJpUEJqdLlKw9oOW9WOFwaBdYIlFDdYxW2FOwhgMg/G4vByBHrj7kzW1PPtifko
	 7OAhCR3rexzJI2h39TJYyfb6yLZfVCNtep9gIC6H+0C/JgMG9Tt4w1nmPRNOzKnfkQYq+
	 gVDvn/UxHpn1bdhPfgKzdPwIZhYRYb9qCcY/Of4FgE7uu2V39jMQOvJMtfVeP5iRHCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=agEmmGco;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1BE606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 23:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1BE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=agEmmGco
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57e3f40cc16so203991b6e.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 15:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773409; x=1797378209; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
        b=agEmmGcoWZ7S6f/78iVlZmSqP5bU51pLS8VJqOkZJv/TVM3sfGJWSoXzT6kv1PyUul
         dp34zo1qZlpc5sIo9rqBet/k/xbRchS1RLxoPdeabDchmwxU/+Bv33snhwD41iWl9l9i
         hpoi1fHgUOpSL2vkOrFe+QwtIR21rjaVllr4abTj31F9TsW1I+H3MMw8J0lPbPpTqAaH
         wIjXOOSqR51QsTYTIOcYRJCnP8RQ1Kj7IsuT6fAOcI9AIu08Nckgt3pE5PWrpA2tXAiK
         L0WN1Fopp1x9/kIG32LIX/FOFFQVXJQOh5tcmhONpnA15uPWJKQwWDr+MzczY9u1mxHN
         aEAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773409; x=1797378209;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBOF7oX4Q7GeSGkrP0BIZgMvrH1KN99T0QCfOrXKBsA=;
        b=1y9ViXV2xzWDFPLEwfUVZZU4XTMafQe0WHl6vny5HMqIGhFwFm+kC2BBjYEcHNeDnb
         cnpWDYK9RmuLTcecBMS0OciCxVhFosno7a2xnSVkV15uSOOO04KUcKpkYo73Lqi5Qz6T
         wqFuNkvPIVL4jVIOXBB+uvN4Z25cthhDts46+dapLwpLMBBbk8gLgDOJnRpV1R5As9es
         YsVo0oZBk0qCREFBOmcG7rOPYB9/nxSJGwm3rDPXreFLQNsi68uSAweuog0tLW3B9lsu
         Ab3tQfqp1/SNhCwNgR8hLsRit0FWIQsYq0yN8EpmHaj3ra6E8LuE0QNOsODc67gKTBZo
         HBFQ==
X-Forwarded-Encrypted: i=1; AL+hErGlDYj4QAUxWoifJ/8PFdtfIe64eaO18UAP/fPYNR+ekXIMSuEDZZ9Y98yPBQl6/eff47KhQSWQVm+/ukdMa5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GEYwFLj2URmMiUzCIfI+NglwLMllopaZUro2xeSC/jr0YJwLG
	S0y69fHIMystF8BUCEgsOaJ8yBEKO4Epku9q5sJIR5+i5IAbsEdmAf5jgx3B6GQ1KRmClh6O0vt
	sTnLIzQ==
X-Received: from jagi15-n1.prod.google.com ([2002:a05:6639:4f:10b0:624:4b09:1a9b])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1a13:b0:573:3dcc:b181
 with SMTP id 5614622812f47-57f93e67a76mr729164b6e.57.1796773409378; Tue, 08
 Dec 2026 15:43:29 -0800 (PST)
Date: Tue,  8 Dec 2026 23:43:19 +0000
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234322.886919-1-avagin@google.com>
Subject: [PATCH 0/3] selftests/mm: a few minor fixes in soft-dirty and mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes three issues in the mm selftests:

- softdirty_supported() can fail to find the VmFlags of its test page
  if the page is merged with an adjacent VMA.

- map_fixed_noreplace and mremap_test don't build with older glibc
  (MAP_FIXED_NOREPLACE needs 2.28 and MREMAP_DONTUNMAP needs 2.32).

- madv_populate's test_softdirty() fails when THP is enabled and
  transparent_hugepage/use_zero_page is 0.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org
Cc: linux-kselftest@vger.kernel.org

Andrei Vagin (3):
  selftests/mm: prevent VMA merge in softdirty_supported()
  selftests/mm: include <linux/mman.h> in map_fixed_noreplace and
    mremap_test
  selftests/mm: disable THP in madv_populate test_softdirty()

 tools/testing/selftests/mm/madv_populate.c      |  7 +++++++
 .../testing/selftests/mm/map_fixed_noreplace.c  |  1 +
 tools/testing/selftests/mm/mremap_test.c        |  1 +
 tools/testing/selftests/mm/vm_util.c            | 17 +++++++++++++----
 4 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

