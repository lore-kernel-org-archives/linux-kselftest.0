Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257623;
	b=YoRifEjo4rEgYbXFJzXcxSkWeEfuNys9HQCLRB2SJs5uuPPJX9tmFoveXrUj1gN5oOsH
	 +1rDndzCq4VOzFXN5j44NiBpJFHIqMu8AYjoHVUgmpEhNy/ozKBJoZsCCZKIjzLiEBRai
	 IXkP8HeNFidgZFTJFOn0zYtL5VjYk2ObJ7xUb/xjP1K/PsKd57nt/lGezid5mpGLCgIEa
	 M3Ifq9GpL0HBNx3TIP4owjzyO5a5uswrgbR3aNHHgzZ9slWfvd4VZZujATBbB9aUUd2pR
	 y3xjMGuYoJm2bmUEg8r63asYULy3e8n+X25Hb4YV/mfw54WG+rzPUBoUzzX4qyK8Tww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nsk6ihdnGkIfsRdciEIxD9Dh1LwJEAtTqQvGzzH5TjI=;
	b=4Tz/iZy7r+O3ep0yYoNTD7arfElwDhUcVrb8HPmncRm+xh1nE9WHzNgJ8ccxNecwRNJB
	 Gd0rzP4ANzmW92dSbBLdUjbB/oI+BJI8kpgQIY57eNasYCcn3a4aF993LiZy5UNv3QVY/
	 89z6iXLRAV9DGrPHEvS++SA9lhLHdVDiMyn3k6GpB/kDpP/gwhUXHPrSOvkZn+RgAQQGR
	 obLc6wJPhLKbjn1TEW2uVV4Cn3baKT69unnOeQesdV+U1RqUocAednzg9VUVdj102x9We
	 MlD459AuFvrzjyOo8aNBoqgJaWP1HFFmoAWP4yE9nmRIcUJYBlbL8BJnFDOx7O8VAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQBjbyTC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E907D606A327
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 14:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E907D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQBjbyTC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1548856eec.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 06:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257622; x=1797862422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nsk6ihdnGkIfsRdciEIxD9Dh1LwJEAtTqQvGzzH5TjI=;
        b=CQBjbyTCeF7tKsfQYYQlyVmiQ9WuzfrsSbelLnIVxYBkeKsZ4WdtIvYGNzH/HM0aDt
         M40T7wE1YWr0vGVbIREUDF2Xm60QAFNsYnxWnsmlP+CE/GNYVlvI/BlwMhNQ74mnqbRr
         6+EUgpWOsl/LffHUcM2o32UX+WwUet8Vswi3xkVwo/tGn8GL6h9dXRAnqz2Zjtqy7RQB
         RSWhOvRkDN1TRdUXkK6nXFl9u2a3rIZRmdepLcNtM9BkS+SBCQsJGFqxNRIVn5N+D58w
         noAx2Q127PKUPDWblsUVXAPbY7qMB4X2KvWjRu8y6fdOszAugSuxwhGAs7NPimyk2qaD
         Guag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257622; x=1797862422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nsk6ihdnGkIfsRdciEIxD9Dh1LwJEAtTqQvGzzH5TjI=;
        b=zEiN96gMSjXBml+ePJI6BWwzCOhAVv4spEfnoaCPssNS8sZ1X2KXR63dz8B6Ubogcr
         uLnPtZGAwSMLEzopqlcbLxASyDh+InL+b1sAc9pLuC14Y79yle4lTSOUL2L4n/BlBYkG
         B82HM6bjvwLtB+lNfQ2Qit0TfVpWBBoXvI5RUX3e/qBUR3BpnKzduMGFba5vpmQR2RQP
         VTMQsV6XLdQgrKqj4Sl5MplU8V+N5M+5/8tEmFZEg9pDavI3RLSKXxQeA033bDZJWIM7
         qhjsR/TzI9Xke2tPtNFOFl6cb9EPIJkhyAQbgs4tVsKcsbVOndWcx6jCM+QTxJTeHKWd
         04dw==
X-Forwarded-Encrypted: i=1; AL+hErGqjMDBxC2iVWcgVnuj25oPNWTFWEocowcq1Lz95ED6xtoMxhWZ8/0TJqssYxtt2yJewR7sCdsFOS0JHyKfq0I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkTloV09HNVYrWSHzvbLfvqB2Xh5kC/3TJANRQPu2mvwhpfKVo
	lTYP1DLRPgjvlezC9voq2m1wlxYus4hy6XAGR7bxH8Yw0d6NQVPbJDAH
X-Gm-Gg: AZFdTZeEFZssgrtdt9ef/ktc3ma3l/DG1S0OKfR5UdMdFJ431c3TiFQ3y9CLA7OxgNF
	MHrhFJHc8y6mRsuITwMbLxfAVtOtYIh4BaV8ZzJv4r5j2gQkYUWuajSiNPCusnZFd3KiaB+0FFU
	PYv0MbcUPPJtzCfaYs7sK4ft20rjf+WouOcSqvzhvDXzgJzHM8OB6OmZzd3gKSu0+iBVbp9XXs5
	/F8dpuDsfmrfFHbRBTzflwq/IlvZaqHxQa73hN9GsoDUsQf2vG8qjUcoiT6idAm6AuX/BaNJ1T/
	wOb/bgiAQNMmUQmdqPkl7Z4Pe4zh94Pttj/QZLR7FnyNQwvYEWrMquKHDdXHMTqe2cSJx67veu3
	wGdWJKKLcF3bPWwAmVxiTs6xtXX0YWeGJIeRYTIrdS1XXP3e1Vh+oeVVA4+za5GrMncZddyCydm
	wJDhJQAdlkmWXBgj37vFkzBPfqFyUBo3kEMQHX+nUXVaaCjo9XdEfQ70e7NRy0uCi4kGv94dbvA
	VEqr17bEEqrc246YIpoOeuEqSAA7/s4j8ME2xfRezI/TmAmTW4JmQBZ0xzOv4vDelP4WNr43OMX
	iIqdcS3CCJT9l+d7eSa5AVzFk+2DQKca3p3eiXfmCit7CTJbPPfddByQa8dKGTB2ax+cCVYHV20
	Uf5eHLWI5YqeWVtQ=
X-Received: by 2002:a05:7301:5f16:b0:389:a95f:28ed with SMTP id 5a478bee46e88-389f6393dbdmr9049978eec.11.1797257621881;
        Mon, 14 Dec 2026 06:13:41 -0800 (PST)
Received: from mariano-dell.taild6b28d.ts.net ([2803:9810:8266:bb08:e3fb:17cb:cda0:56fa])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212396esm23808815c88.5.2026.12.14.06.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:13:41 -0800 (PST)
Sender: Mariano Baragiola <mariano.ignacio.baragiola@gmail.com>
From: Mariano Baragiola <mbaragiola@linux.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Hangbin Liu <liuhangbin@kylinos.cn>
Subject: [PATCH net-next v4] selftests: net: hsr: reject duplicate ping replies
Date: Mon, 14 Dec 2026 11:13:36 -0300
Message-ID: <20261214141336.2299286-1-mbaragiola@linux.com>
X-Mailer: git-send-email 2.52.1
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

The output normalizer in do_ping_long() discards ping's duplicate
counter. A summary with ten replies, one or more duplicates, and no
loss can therefore pass even though the test says that it rejects
duplicates.

The netdev CI debug jobs exposed this as a real HSR failure. A local
debug-kernel run based on the same CI configuration failed 9 of 30
full hsr_ping.sh runs. Each failure received ten replies plus one
duplicate. The failures covered HSRv0 and HSRv1, VLAN and non-VLAN,
and IPv4 and IPv6. Before each failed ping, all three node tables held
both expected remote nodes and no zero address. Waiting longer for the
node tables would not prevent these duplicates.

A separate netem reproducer can test the parser without changing the
kernel. Duplicate replies make the unpatched helper return success:

  ip netns add a; ip netns add b
  trap 'ip netns del a; ip netns del b' EXIT
  ip link add va netns a type veth peer name vb netns b
  ip -n a addr add 192.0.2.1/24 dev va
  ip -n b addr add 192.0.2.2/24 dev vb
  ip -n a link set va up; ip -n b link set vb up
  ip netns exec b tc qdisc add dev vb root netem duplicate 100%
  cd tools/testing/selftests/net/hsr; source ./hsr_common.sh
  do_ping_long a 192.0.2.2

Reject a positive duplicate counter for both iputils and BusyBox
formats. Keep the existing normalizer for other ping summary
differences, and include one more field so an explicit zero duplicate
count remains valid.

The netem duplicate case failed as expected after the change. Clean
iputils and BusyBox runs passed. Eighteen format fixtures passed.
hsr_ping.sh, prp_ping.sh, and hsr_redbox.sh passed against the host
kernel; hsr_prp_redbox.sh skipped because that kernel lacks PRP
RedBox interlink support.

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Mariano Baragiola <mbaragiola@linux.com>
---
Changes in v4:
- Drop the proposed node-table readiness patch. Local debug-kernel
  reproduction showed complete tables before all nine failures.
- Add the 30-run debug-kernel result to the commit message.
- Keep the parser change identical to v3.

v3: https://lore.kernel.org/netdev/20261210101706.2637760-1-mbaragiola@linux.com/

 tools/testing/selftests/net/hsr/hsr_common.sh | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
index 1dc882ac1c7..dcffc40b43d 100644
--- a/tools/testing/selftests/net/hsr/hsr_common.sh
+++ b/tools/testing/selftests/net/hsr/hsr_common.sh
@@ -37,6 +37,7 @@ do_ping_long()
 	local netns="$1"
 	local connect_addr="$2"
 	local ping_args="-q -c 10 -i 0.1"
+	local dup_re='[[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?,'
 
 	if is_v6 "${connect_addr}"; then
 		$ipv6 || return 0
@@ -50,9 +51,10 @@ do_ping_long()
 		return 1
 	fi
 
-	VAL="$(echo $OUT | cut -d' ' -f1-8)"
+	VAL="$(echo $OUT | cut -d' ' -f1-9)"
 	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
-	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
+	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
+	   [[ "${OUT}" =~ ${dup_re} ]]
 	then
 		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
 		echo "Expect to send and receive 10 packets and no duplicates."
