Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805210;
	b=L82J9aYQ9zJqSDWmPvusGaL5sAfGqmXQRTDXUl3esaf2R7TLC+9YZrbroy5AsH4H5y67
	 S91NaBI9mAjxgw0zxCBD9VCNHpJ6WZ3LX3ZJM2fR0Y+jzxWF3HytraMfqcijuq8yRkMns
	 kC8wd7u39M5APou+WIvvat3l09kGYqDyVgDjRSbQfe1eFuX5NRCtTEtG6nJdR8iNO0wiB
	 bZgP+CiSAAvWFVo7stjQkcE9TaLQvzMByFBiaQK6Yyk0vQLgbmbGITxLqjvlzIaB7I0xk
	 bVVBAue2MsbG5D131j0GJRtJoxuVNF+yIanmo9UGqjGlZMS8Jg6rFST07F+YSy/l1BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805210;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=F7lsmfhlJSNFZXdwAeGYQls05BvLl5ohgbAbPO6M5eY=;
	b=Spf6GURJWClm0QeugwiKCpaDjFrz95DxGbW74Bp23LLSCv2rzUmdr4Oj7ssCtGYHHDN6
	 EAa3BZcQDPs24/MFqLBo63czUq/IfnAidZbVNL7IKgSauo51GFn5IN4P7SpzYgDQ7HAJK
	 HHubG3J7QpMvr21LS0o7iALS1rAWZ8tXHSiiRPC02yA4SPM3wMEAOWF51jXtUVPkZD3a2
	 8jpwvpyzyj+dBdZP8Mmubw3SQqpw4MvnO/AG0ozUgxXnfdaLjBWR5NbQKNK8hSJiUMQ3a
	 lopKWDu0Lro+bf56MYfUckOBUaKqLUj0J+L+YyOqaYqjDKGYcSCDfCO94WkLzl4ggLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD59606A32F
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 08:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD59606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so108974137.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 00:33:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796805209; cv=none;
        d=google.com; s=arc-20260327;
        b=BvVoqBoQIuudpS5al8tMKHrH+AI11/T3a+yB3J3HOL19yCiMRz3ZwJhsqgrTTAkvAj
         RvTntRQ2ZUNz4zipEn5VSaHmbZje02xZqF5SZW96pPaTEhsgt+eNdXpbKy3LkjinZGwo
         MaSxNY99Z0hFOsNU39GjwiQozoKD46gbIgFLgotF5O6HPGxweLi/rnNlONwhCmumKHzj
         vdZjVrFXzYO/M1OUh29588iYI6bWB5CF0fhvTfb1HT3+98daSjifUS+gVdR20z63XczU
         AUXkQn20UJdUhTu57oSw7tiNYB1x+lNEldZ0qUnybmzqBqFHGzrOXyR7YGSEzhuXvAmv
         c1qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from;
        bh=F7lsmfhlJSNFZXdwAeGYQls05BvLl5ohgbAbPO6M5eY=;
        fh=Mbb1gb4hXSs3G3KKtNIrPn0bpobG8junzCr00CH3E98=;
        b=poaXjvsch5yGGVdUQ5FM2pVO2gPKafQpfGG1LAuupY7zSBkjHX117F/V5VwCBkXrUK
         T8PBHSXWhYznBCP8p6//e+8HrC7b/RD+RxxCZLMYs4PZQzNypTk78tf24rJwXtAR0nfA
         9Fy/p9gGVdsws5/oGgZtd2/PYit43kbZr/doCJNc7lSvFrE9hHvbw7AKTpJkLbfOqbFV
         KvIiLyFw1ldoUwD5zxXuSWBjG/XO2PfSXlPHtM6x2C5B7msV59bFdsLQTTe1+RpAA2mr
         mL053GhZrqQzXFOpbE3sfkxfTd+XZxNrTjx5/wbhsdzacThcZN32Y/gcifVeXyxgnLY1
         63Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805209; x=1797410009;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F7lsmfhlJSNFZXdwAeGYQls05BvLl5ohgbAbPO6M5eY=;
        b=DOvEugEsID/lhtiEeNujFEwY+BhMvJTOImiUiWayvtijbYP4LXxWRfFFxl+GsV6fZL
         EvGCnW0VM3RuaFHTtMi+VmpzjTxL34T+yccgRv+8rYE+geaoXTrcPMLGn7aK5C06S1cW
         tng0aeTjuSGSWzhPD4nlJcYO0XE47nezxR/AfP2yjRVGAyMj/RVMmdBEWtrP4EwR1sVA
         +sf+Xj2vx6qbVoL86j8WkEXLWBOyagjpett7EWKMxt4Ldx+vj12H4nhVXFKyN7OVAJtJ
         O3sVFCi9PJqAvw/Uy4lDPRxD8Y7FL+xFoUId8lBVxzAzHjkMN8dLZs1Y2rYdaLSAHvsx
         Ke0Q==
X-Gm-Message-State: AB4q+uEFVePa6frJp+zmTdxZhqpmMpl4C0aYAXCUtxISi08JyyYPGIfY
	YFTwjpDx8CkyUu3kXjW3DNX2MkSSdDue5SmARWHiWUoAzCNpPNZo89BvE1g3S8QJzGJs8iwWDae
	0rfdieA9azP3UFy1oaQ3bLOk50VsLh726xFGg
X-Gm-Gg: AZFdTZcE2R9t8jfGti80gmV9Gcmg7nzyGGDXmWeqJrThIVg3ei2T4o2qRTOh4sofrI4
	W9cTZb5icRpR07Jix++1XngQ5g0zae1yuMjOne4MBunFSIx76XM+2ItaXDZUyXXTec6YfT0JpMi
	GFtZGeHEPUN7M05wNt/jQbGXSCdfiMqI8yA1pp++Nr999H5KSz51e20FsbjgLH68eQuHTokVk/H
	CKzjvU+fQb/gssE81DKJ4vXk/GGmwV1ecIPA8K2VEGAi4y7XOMtYOM9nbdMeRLlGX7ZqFHXHS9k
	YVJnbNDyprdCBGR7lfdEPzZoQG/D240TddasiLeYEpToqF2X5vZZWb8u42Bd/xb37MI/npM1MvJ
	4PSLlylFSyK+QeJ1nXQXlS/lAvSfamhcZ9csPXExbwDEQjrf6MabSQ/jYELaiwGJzTgyCflloDm
	buPhGgIK1islE=
X-Received: by 2002:a05:6102:6d5:b0:7c5:4da3:aefb with SMTP id
 ada2fe7eead31-7db48fbd7d3mr609587137.34.1796805208843; Wed, 09 Dec 2026
 00:33:28 -0800 (PST)
Received: from 511566560828 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 00:33:28 -0800
From: Mariano Ignacio Baragiola <mbaragiola@linux.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 00:33:28 -0800
X-Gm-Features: Aa3M54q9IXS-vvKYTl42i1cJrTBwbl9Y6k7894YKgHN08Xp5fGQxwY3ApOLOU4o
Message-ID: <CAEEjyQDMPn9F5sWsGYWPaOkE42vZ7VhVVfUjquRRC4J9XZEE0Q@mail.gmail.com>
Subject: [PATCH net] selftests: net: hsr: reject duplicate ping replies
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	shuah@kernel.org, lukma@denx.de
Content-Type: text/plain; charset="UTF-8"

The output normalizer in do_ping_long() discards ping's duplicate
counter. A summary with ten replies, one or more duplicates, and no
loss can therefore pass even though the test says that it rejects
duplicates.

Gemini 4 Neon in Antigravity CLI found the bug during code review.
Confirm it with a live veth pair and netem, without changing the kernel:

  ip netns add a; ip netns add b
  trap 'ip netns del a; ip netns del b' EXIT
  ip link add va netns a type veth peer name vb netns b
  ip -n a addr add 192.0.2.1/24 dev va
  ip -n b addr add 192.0.2.2/24 dev vb
  ip -n a link set va up; ip -n b link set vb up
  ip netns exec b tc qdisc add dev vb root netem duplicate 100%
  cd tools/testing/selftests/net/hsr; source ./hsr_common.sh
  do_ping_long a 192.0.2.2

iputils reported 10 received replies and 9 duplicates. The unpatched
helper returned success. Reject a positive duplicate counter separately
for both iputils and BusyBox formats. Keep the existing normalizer for
other ping summary differences, and include one more field so an
explicit zero duplicate count remains valid.

The same live reproducer failed as expected after the change. A clean
veth run passed. Live BusyBox duplicate and clean cases behaved as
expected. Eighteen format fixtures passed. hsr_ping.sh, prp_ping.sh, and
hsr_redbox.sh passed against the host kernel; hsr_prp_redbox.sh skipped
because that kernel lacks PRP RedBox interlink support.

Fixes: 40b90bf60ce1 ("test: hsr: Extract version agnostic information
from ping command output")
Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
---
 tools/testing/selftests/net/hsr/hsr_common.sh | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh
b/tools/testing/selftests/net/hsr/hsr_common.sh
index 1dc882ac1c7..9c94597b0ac 100644
--- a/tools/testing/selftests/net/hsr/hsr_common.sh
+++ b/tools/testing/selftests/net/hsr/hsr_common.sh
@@ -50,9 +50,10 @@ do_ping_long()
		return 1
	fi

-	VAL="$(echo $OUT | cut -d' ' -f1-8)"
+	VAL="$(echo $OUT | cut -d' ' -f1-9)"
	SED_VAL="$(echo ${VAL} | sed -r -e
's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2
received \3 loss/')"
-	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
+	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
+	   [[ "${OUT}" =~ [[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?, ]]
	then
		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
		echo "Expect to send and receive 10 packets and no duplicates."
-- 
2.52.1
